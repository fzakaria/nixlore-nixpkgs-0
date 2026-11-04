From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vinegar: enable structuredAttrs
Date: Wed, 04 Nov 2026 15:56:22 +0000
Message-ID: <583216.patch.fe67252801fe@nixpkgs.nixlore.dev>
In-Reply-To: <583216@nixpkgs.nixlore.dev>
References: <583216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583216/commits/fe67252801fe8e590fbf442643535073cb014c9c
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vinegar/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index db9502ea469f..4d88ee2b0f72 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -94,6 +94,8 @@ buildGoModule (finalAttrs: {
   pname = "vinegar";
   version = "1.9.4";
 
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "vinegarhq";
     repo = "vinegar";
