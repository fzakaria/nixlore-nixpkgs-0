From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sonobus: 1.7.2 -> ios_1.7.3
Date: Thu, 30 Apr 2026 09:31:28 +0000
Message-ID: <515020.patch.57ecf4354038@nixpkgs.nixlore.dev>
In-Reply-To: <515020@nixpkgs.nixlore.dev>
References: <515020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515020/commits/57ecf43540384a8c675fbe015835c500e103cfbe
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
 
