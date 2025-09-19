From: "Lucy" <git@lucy.giving>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_update:_inputplumber_0.60.8_=E2=86=92_0.63.1?=
Date: Fri, 19 Sep 2025 03:01:26 +0000
Message-ID: <444201.patch.9a1d144a0db5@nixpkgs.nixlore.dev>
In-Reply-To: <444201@nixpkgs.nixlore.dev>
References: <444201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444201/commits/9a1d144a0db56a162bebcd7ac3485d0ae154da69
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inputplumber/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inputplumber/package.nix b/pkgs/by-name/in/inputplumber/package.nix
index c60c6b1e1d55..ac143e9d36ea 100644
--- a/pkgs/by-name/in/inputplumber/package.nix
+++ b/pkgs/by-name/in/inputplumber/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "inputplumber";
-  version = "0.62.2";
+  version = "0.63.1";
 
   src = fetchFromGitHub {
     owner = "ShadowBlip";
