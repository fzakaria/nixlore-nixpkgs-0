From: "Jared Biel" <jbiel@bushelpowered.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pritunl-client: 1.4.4752.50 -> 1.4.4823.50
Date: Thu, 03 Dec 2026 00:58:37 +0000
Message-ID: <596869.patch.2bd3429d240d@nixpkgs.nixlore.dev>
In-Reply-To: <596869@nixpkgs.nixlore.dev>
References: <596869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596869/commits/2bd3429d240d3968b6560c9dc065ad49a3d687ce
X-GitHub-Login: jbiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pr/pritunl-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/pritunl-client/package.nix b/pkgs/by-name/pr/pritunl-client/package.nix
index 5239bea2ade7..9ce8dc102040 100644
--- a/pkgs/by-name/pr/pritunl-client/package.nix
+++ b/pkgs/by-name/pr/pritunl-client/package.nix
@@ -21,12 +21,12 @@
   withWireguard ? stdenv.hostPlatform.isLinux,
 }:
 let
-  version = "1.4.4752.50";
+  version = "1.4.4823.50";
   src = fetchFromGitHub {
     owner = "pritunl";
     repo = "pritunl-client";
     rev = version;
-    sha256 = "sha256-BJWm+nuqt9+wqmFsYqJap9vHvMQIusCnH4k8UzBjfbs=";
+    sha256 = "sha256-YrgMP+7mXF5Sm4MPOgDqjNwG8JI9jQhi1fQszwIsGYg=";
   };
 
   cli = buildGoModule {
@@ -47,7 +47,7 @@ let
     inherit version src;
 
     modRoot = "service";
-    vendorHash = "sha256-Zdu3Sx/YIEPOohVgkRaT2cnLmY+96Lu8kl1ZC91e/xU=";
+    vendorHash = "sha256-hmsajoaz1s1zDnhFQ91M+LotkotLr7ON3haclDakjko=";
 
     nativeBuildInputs = [ makeWrapper ];
 
