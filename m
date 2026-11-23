From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bttf: 0.1.4 -> 0.2.0
Date: Mon, 23 Nov 2026 00:59:26 +0000
Message-ID: <591922.patch.728c1d7a38e4@nixpkgs.nixlore.dev>
In-Reply-To: <591922@nixpkgs.nixlore.dev>
References: <591922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591922/commits/728c1d7a38e4915e3ccfdeddd3236f397bcef263
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bt/bttf/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bt/bttf/package.nix b/pkgs/by-name/bt/bttf/package.nix
index e5c86fe0248c..5c26da2ec529 100644
--- a/pkgs/by-name/bt/bttf/package.nix
+++ b/pkgs/by-name/bt/bttf/package.nix
@@ -7,17 +7,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bttf";
-  version = "0.1.4";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "BurntSushi";
     repo = "bttf";
     tag = finalAttrs.version;
-    hash = "sha256-KB9ix/4UTNoxXAT+EuCtcjjFKurwPYrYBcx4H2ctv/E=";
+    hash = "sha256-x1lr4cgv0v2USRxO4boo27JZ2RVs5K/pwtvrOYab6UQ=";
   };
 
-  cargoHash = "sha256-afmzxV+rN2Cw1cQltsml4Z6NsP3E5FEf/VY9RRWE+uc=";
+  cargoHash = "sha256-gcHXs4ac+CO+ifZ2Yc4hViHAnpRKbbuT4TKrFdzyK0A=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
