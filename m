From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] decoder: fix version, use hash
Date: Wed, 29 Jul 2026 02:00:43 +0000
Message-ID: <546917.patch.08da3c69696b@nixpkgs.nixlore.dev>
In-Reply-To: <546917@nixpkgs.nixlore.dev>
References: <546917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546917/commits/08da3c69696b6b418e56b24c73504e918ea63bb4
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/decoder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/decoder/package.nix b/pkgs/by-name/de/decoder/package.nix
index b6e553758f42..1806614ebc2b 100644
--- a/pkgs/by-name/de/decoder/package.nix
+++ b/pkgs/by-name/de/decoder/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "decoder";
-  version = "unstable-2021-11-20";
+  version = "0.4-unstable-2021-11-19";
 
   src = fetchFromGitHub {
     owner = "PeterPawn";
     repo = "decoder";
     rev = "da0f826629d4e7b873f9d1a39f24c50ff0a68cd2";
-    sha256 = "sha256-1sT1/iwtc2ievmLuNuooy9b14pTs1ZC5noDwzFelk7w=";
+    hash = "sha256-1sT1/iwtc2ievmLuNuooy9b14pTs1ZC5noDwzFelk7w=";
   };
 
   patches = [
