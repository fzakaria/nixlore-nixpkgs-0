From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uptime-kuma: 1.23.16 -> 1.23.17
Date: Mon, 05 Jan 2026 00:44:18 +0000
Message-ID: <477000.patch.1d7f1f8712d0@nixpkgs.nixlore.dev>
In-Reply-To: <477000@nixpkgs.nixlore.dev>
References: <477000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477000/commits/1d7f1f8712d04a21e1b01d385ac7fa51cd06e698
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://github.com/louislam/uptime-kuma/releases/tag/1.23.17

Not-cherry-picked-because: unstable is at next major version
---
 pkgs/by-name/up/uptime-kuma/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/up/uptime-kuma/package.nix b/pkgs/by-name/up/uptime-kuma/package.nix
index 087f5c4c35b1..2625d8cb1cd2 100644
--- a/pkgs/by-name/up/uptime-kuma/package.nix
+++ b/pkgs/by-name/up/uptime-kuma/package.nix
@@ -10,16 +10,16 @@
 
 buildNpmPackage rec {
   pname = "uptime-kuma";
-  version = "1.23.16";
+  version = "1.23.17";
 
   src = fetchFromGitHub {
     owner = "louislam";
     repo = "uptime-kuma";
     rev = version;
-    hash = "sha256-+bhKnyZnGd+tNlsxvP96I9LXOca8FmOPhIFHp7ijmyA=";
+    hash = "sha256-isEo2Ns5bQni17UvJfzxg5c9LllaLoRIy/mI0+whGU0=";
   };
 
-  npmDepsHash = "sha256-5i1NxwHqOahkioyM4wSu2X5KeMu7CdC4BqoUooAshn4=";
+  npmDepsHash = "sha256-WcmVttiubza9uq5jjzt/xnztDnM42DZXnu5BgWbpDbM=";
 
   patches = [
     # Fixes the permissions of the database being not set correctly
