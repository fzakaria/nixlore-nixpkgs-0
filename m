From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] chromium: enable structuredAttrs for esbuild
Date: Wed, 04 Nov 2026 08:49:48 +0000
Message-ID: <583105.patch.98b17a6a1590@nixpkgs.nixlore.dev>
In-Reply-To: <583105@nixpkgs.nixlore.dev>
References: <583105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583105/commits/98b17a6a1590112e8c76da402cff57f86ce80978
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/common.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 48aaa4a9684e..0d5ffe19b140 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -327,6 +327,8 @@ let
     pname = "esbuild";
     inherit (_esbuild) version;
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "evanw";
       repo = "esbuild";
