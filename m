From: "Mia Moir" <me@archess.mn>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] consul-alerts: fix meta description
Date: Wed, 27 Aug 2025 10:58:32 +0000
Message-ID: <437476.patch.611d6372ef47@nixpkgs.nixlore.dev>
In-Reply-To: <437476@nixpkgs.nixlore.dev>
References: <437476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437476/commits/611d6372ef47603363b8aa2d9931c552c273f2f5
X-GitHub-Login: archessmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pulled from README on homepage
---
 pkgs/by-name/co/consul-alerts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/consul-alerts/package.nix b/pkgs/by-name/co/consul-alerts/package.nix
index 5cf18d05c0b1..eada190a71cf 100644
--- a/pkgs/by-name/co/consul-alerts/package.nix
+++ b/pkgs/by-name/co/consul-alerts/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
 
   meta = with lib; {
     mainProgram = "consul-alerts";
-    description = "Extendable open source continuous integration server";
+    description = "A highly available daemon for sending notifications and reminders based on Consul health checks";
     homepage = "https://github.com/AcalephStorage/consul-alerts";
     # As per README
     platforms = platforms.linux ++ platforms.freebsd ++ platforms.darwin;
