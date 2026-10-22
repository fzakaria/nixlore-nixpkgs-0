From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pipewire: 1.6.9 -> 1.6.10
Date: Thu, 22 Oct 2026 17:59:58 +0000
Message-ID: <577480.patch.5b5b22c076e8@nixpkgs.nixlore.dev>
In-Reply-To: <577480@nixpkgs.nixlore.dev>
References: <577480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577480/commits/5b5b22c076e800875a3eb01075a5a99ade8f4d79
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.freedesktop.org/pipewire/pipewire/-/compare/1.6.9...1.6.10

Changelog: https://gitlab.freedesktop.org/pipewire/pipewire/-/releases/1.6.10
---
 pkgs/by-name/pi/pipewire/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pi/pipewire/package.nix b/pkgs/by-name/pi/pipewire/package.nix
index b1161e3c2642..11381b907a2e 100644
--- a/pkgs/by-name/pi/pipewire/package.nix
+++ b/pkgs/by-name/pi/pipewire/package.nix
@@ -88,7 +88,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pipewire";
-  version = "1.6.9";
+  version = "1.6.10";
 
   outputs = [
     "out"
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "pipewire";
     repo = "pipewire";
     tag = finalAttrs.version;
-    hash = "sha256-YmICqzAHRuLoGuZ5UwvfLotOr04/usEPsRIKZXF4SLI=";
+    hash = "sha256-oUzg/CTPQxCT3CqLoAHGHSBj1ecIBL3noj79qne7Fww=";
   };
 
   patches = [
