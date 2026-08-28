From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: 1.3.1 -> 1.3.2
Date: Fri, 28 Aug 2026 13:17:41 +0000
Message-ID: <557379.patch.21a4271dd503@nixpkgs.nixlore.dev>
In-Reply-To: <557379@nixpkgs.nixlore.dev>
References: <557379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557379/commits/21a4271dd5035d29a0e6e44b75a65fa3badf8f5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
index 9361e37f9218..4c1c2c1e3260 100644
--- a/pkgs/by-name/gi/gitpulsar/package.nix
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitpulsar";
-  version = "1.3.1";
+  version = "1.3.2";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage rec {
     owner = "ilshat-apps";
     repo = "gitpulsar";
     tag = "v${version}";
-    hash = "sha256-TjfCZ7u8OgPJcgwoizfEcojYD1RJXyLejHVvlkTHseE=";
+    hash = "sha256-ub+Ynrj4ywoqmwMUiOS3Vm7GTfW9XQm95CGC0tyjNVk=";
   };
 
-  cargoHash = "sha256-/+Ol4dsTEBgAUmGyE0rmkI56zjL6giSwoZ1VWFnDKrM=";
+  cargoHash = "sha256-cITAEueoahctN0I79WXIP8QiUjsOIE8wsY/Y9YBC/PU=";
 
   nativeBuildInputs = [
     pkg-config
