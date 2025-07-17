From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.2.20 -> 0.2.21
Date: Thu, 17 Jul 2025 00:34:00 +0000
Message-ID: <425955.patch.859966d90014@nixpkgs.nixlore.dev>
In-Reply-To: <425955@nixpkgs.nixlore.dev>
References: <425955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425955/commits/859966d90014a2bd288a95bd5edadae5dba423fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index d01782eb0363..a036448cf21a 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -53,17 +53,17 @@ let
 in
 rustPlatform.buildRustPackage rec {
   pname = "rio";
-  version = "0.2.20";
+  version = "0.2.21";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     rev = "v${version}";
-    hash = "sha256-/RQPjT5IIhV6bp3u5BhsCglGIJbQoBKIJ88U2Tp3qVE=";
+    hash = "sha256-iaDNi9oIIYLYiFvy4wdUQnt1uvv0Z3hLlSFl4u70/u8=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-T88K2ujB4hskbQW5+urlSdEgN+XSmEEb80eW5gw51Gs=";
+  cargoHash = "sha256-egs3ZGDAC5wE/NkZvW+PoQU9Jgi7Wn0DIUEf1K0Xf9U=";
 
   nativeBuildInputs =
     [
