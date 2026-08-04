From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rio: 0.5.9 -> 0.5.10
Date: Tue, 04 Aug 2026 20:02:23 +0000
Message-ID: <549274.patch.01f06f3e48db@nixpkgs.nixlore.dev>
In-Reply-To: <549274@nixpkgs.nixlore.dev>
References: <549274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549274/commits/01f06f3e48dbe79f1cc4ed2cb5a473486771675b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/rio/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index 9db389175f47..521a05ad6297 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -51,16 +51,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rio";
-  version = "0.5.9";
+  version = "0.5.10";
 
   src = fetchFromGitHub {
     owner = "raphamorim";
     repo = "rio";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gZW7qPGDxM9+ZKHBJssGH3xvdpStXAzazwNQK/FaIfk=";
+    hash = "sha256-NMbONH9ra+QW8NcdlMhxKtTJv9FCRmJTaJLNdBDxJAI=";
   };
 
-  cargoHash = "sha256-a3JO5CQ8nGucXEWdO5jZD4xPOs9SQlHvI9kjd94nGNc=";
+  cargoHash = "sha256-7Yxy6jBUCHnT6ZU6Zkse4WorOuO4Ex0nb+yXu5mhP1g=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
