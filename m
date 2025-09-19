From: "Pranav Tenginkai" <tenginkai@dmz.rs>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] sydbox: 3.37.9 -> 3.38.5
Date: Fri, 19 Sep 2025 10:59:46 +0000
Message-ID: <444305.patch.8d30b62ddd22@nixpkgs.nixlore.dev>
In-Reply-To: <444305@nixpkgs.nixlore.dev>
References: <444305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444305/commits/8d30b62ddd22e6e2790eb46f9393b99c0dc5d074
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/sydbox/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/sydbox/package.nix b/pkgs/by-name/sy/sydbox/package.nix
index 5467a2cc958f..9b11c822b226 100644
--- a/pkgs/by-name/sy/sydbox/package.nix
+++ b/pkgs/by-name/sy/sydbox/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sydbox";
-  version = "3.37.9";
+  version = "3.38.5";
 
   outputs = [
     "out"
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Sydbox";
     repo = "sydbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SG19p7TuN7+TX5tafNBU6R48PzT44WqvGydmpfUo+FU=";
+    hash = "sha256-CJcCgZ/Q4oc7U6USU+iZz+kvxcn4MtXH5b3Cwu+45hQ=";
   };
 
-  cargoHash = "sha256-rxlnlu8RziOhSNbCU8ESL0a+f+594E0q+3gmyQLhPaw=";
+  cargoHash = "sha256-1vePKbans/RhOFYqXW/Vvq9hiwqk3z6IwIBEjf+im/A=";
 
   nativeBuildInputs = [
     mandoc
