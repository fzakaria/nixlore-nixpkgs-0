From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libinput: 1.31.3 -> 1.32.0
Date: Thu, 17 Sep 2026 10:53:41 +0000
Message-ID: <564171.patch.f08550e199fc@nixpkgs.nixlore.dev>
In-Reply-To: <564171@nixpkgs.nixlore.dev>
References: <564171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564171/commits/f08550e199fc735717bd4732d1c175447570d0f2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libinput/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libinput/package.nix b/pkgs/by-name/li/libinput/package.nix
index 4df4df9a261d..ebfcd092c0a5 100644
--- a/pkgs/by-name/li/libinput/package.nix
+++ b/pkgs/by-name/li/libinput/package.nix
@@ -53,7 +53,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libinput";
-  version = "1.31.3";
+  version = "1.32.0";
 
   outputs = [
     "bin"
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "libinput";
     repo = "libinput";
     tag = finalAttrs.version;
-    hash = "sha256-2l+YGD1AFTwJRouMg0d3nQX+2me6A4yOB4g2WE2H//g=";
+    hash = "sha256-nPvnFqb/t+1IKbdDzmr5ht/BG2OAl1AJm1c24lBULoM=";
   };
 
   nativeBuildInputs = [
