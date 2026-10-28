From: "bvcxza" <175357591+bvcxza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] monero-cli: 0.18.5.1 -> 0.18.5.4 & monero-gui: 0.18.5.2 -> 0.18.5.4
Date: Wed, 28 Oct 2026 15:09:40 +0000
Message-ID: <580089.patch.510ed3c3618f@nixpkgs.nixlore.dev>
In-Reply-To: <580089@nixpkgs.nixlore.dev>
References: <580089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580089/commits/510ed3c3618f5a6567e5fca28baa48463e001808
X-GitHub-Login: bvcxza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/monero-cli/package.nix | 4 ++--
 pkgs/by-name/mo/monero-gui/package.nix | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/monero-cli/package.nix b/pkgs/by-name/mo/monero-cli/package.nix
index d5507ca1c550..e83582c769d9 100644
--- a/pkgs/by-name/mo/monero-cli/package.nix
+++ b/pkgs/by-name/mo/monero-cli/package.nix
@@ -38,13 +38,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "monero-cli";
-  version = "0.18.5.1";
+  version = "0.18.5.4"; # update monero-gui as well
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero";
     rev = "v${version}";
-    hash = "sha256-RxuhR+GH4Y5kSzNxsqJklRWMbq1K82K3A2V+6JqYR98=";
+    hash = "sha256-tJs55DvYwrp0e4T84eilBccntRPcns1aLYK3wLIrX7A=";
   };
 
   patches = [
diff --git a/pkgs/by-name/mo/monero-gui/package.nix b/pkgs/by-name/mo/monero-gui/package.nix
index d2b4b48e76a2..50aaab9c5430 100644
--- a/pkgs/by-name/mo/monero-gui/package.nix
+++ b/pkgs/by-name/mo/monero-gui/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "monero-gui";
-  version = "0.18.5.2";
+  version = "0.18.5.4"; # update monero-cli as well
 
   src = fetchFromGitHub {
     owner = "monero-project";
     repo = "monero-gui";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-2FlenQtrsoHmRTfU+KhWtg3eVPzz9ktQ3dnOlWhOPC8=";
+    hash = "sha256-z/R7zUVxXr9VXRtRKPh0DX40NbSDcYP1B7yasFGFKvM=";
   };
 
   nativeBuildInputs = [
