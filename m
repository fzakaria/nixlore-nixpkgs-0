From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buf: enable structuredAttrs
Date: Wed, 04 Nov 2026 16:28:43 +0000
Message-ID: <583223.patch.71d48b0a4bff@nixpkgs.nixlore.dev>
In-Reply-To: <583223@nixpkgs.nixlore.dev>
References: <583223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583223/commits/71d48b0a4bffbcff37534f594546c2714e7cea39
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/buf/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bu/buf/package.nix b/pkgs/by-name/bu/buf/package.nix
index e3303208024e..c3fa9a504da5 100644
--- a/pkgs/by-name/bu/buf/package.nix
+++ b/pkgs/by-name/bu/buf/package.nix
@@ -12,6 +12,8 @@ buildGoModule (finalAttrs: {
   pname = "buf";
   version = "1.75.0";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "bufbuild";
     repo = "buf";
