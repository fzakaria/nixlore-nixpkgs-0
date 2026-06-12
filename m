From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobus: 1.7.2 -> ios_1.7.3
Date: Fri, 12 Jun 2026 10:20:19 +0000
Message-ID: <531002.patch.83128a9d5ed3@nixpkgs.nixlore.dev>
In-Reply-To: <531002@nixpkgs.nixlore.dev>
References: <531002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531002/commits/83128a9d5ed31b343a63d7555ee7127192ce3987
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sonobus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/sonobus/package.nix b/pkgs/by-name/so/sonobus/package.nix
index 7ad0b14b6e66..a725be839348 100644
--- a/pkgs/by-name/so/sonobus/package.nix
+++ b/pkgs/by-name/so/sonobus/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "sonobus";
-  version = "1.7.2";
+  version = "ios_1.7.3";
 
   src = fetchFromGitHub {
     owner = "sonosaurus";
     repo = "sonobus";
     tag = finalAttrs.version;
-    hash = "sha256-NOdmHFKrV7lb8XbeG5GdLKYZ0c/vcz3fcqYj9JvE+/Q=";
+    hash = "sha256-kC0VB7dDKJbBmIyENMedGImRQwLqM3mss1VGDStNvGE=";
     fetchSubmodules = true;
   };
 
