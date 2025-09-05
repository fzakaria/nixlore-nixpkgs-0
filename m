From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] baikal: migrate to buildComposerProject2
Date: Fri, 05 Sep 2025 09:27:55 +0000
Message-ID: <440370.patch.8e45196e1ef3@nixpkgs.nixlore.dev>
In-Reply-To: <440370@nixpkgs.nixlore.dev>
References: <440370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440370/commits/8e45196e1ef3cbb8e19b6253e65d76b19b504203
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/baikal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/baikal/package.nix b/pkgs/by-name/ba/baikal/package.nix
index fcdff1452489..da22506b0ba1 100644
--- a/pkgs/by-name/ba/baikal/package.nix
+++ b/pkgs/by-name/ba/baikal/package.nix
@@ -3,7 +3,7 @@
   fetchFromGitHub,
   lib,
 }:
-php.buildComposerProject rec {
+php.buildComposerProject2 rec {
   pname = "baikal";
   version = "0.10.1";
   src = fetchFromGitHub {
@@ -14,7 +14,7 @@ php.buildComposerProject rec {
   };
   # It doesn't provide a composer.lock file, we have to generate manually.
   composerLock = ./composer.lock;
-  vendorHash = "sha256-R9DlgrULUJ02wBOGIdOQrcKiATSSZ/UApYODQ8485Qs=";
+  vendorHash = "sha256-dYg7cULL4gquR5EenA0lD9ZC9Ge4qNwFFDNhELKgSso=";
 
   meta = {
     description = "Lightweight CalDAV+CardDAV server that offers an extensive web interface with easy management of users, address books and calendars";
