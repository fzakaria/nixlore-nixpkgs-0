From: "Mia Moir" <63592337+archessmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] consul-alerts: drop leading article in description
Date: Wed, 27 Aug 2025 10:58:33 +0000
Message-ID: <437476.patch.66fb65e0eddb@nixpkgs.nixlore.dev>
In-Reply-To: <437476@nixpkgs.nixlore.dev>
References: <437476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437476/commits/66fb65e0eddbf1fa906fbe2a1e58304b4c25fc4c
X-GitHub-Login: archessmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/by-name/co/consul-alerts/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/consul-alerts/package.nix b/pkgs/by-name/co/consul-alerts/package.nix
index eada190a71cf..e1f51ad5641d 100644
--- a/pkgs/by-name/co/consul-alerts/package.nix
+++ b/pkgs/by-name/co/consul-alerts/package.nix
@@ -25,7 +25,7 @@ buildGoModule rec {
 
   meta = with lib; {
     mainProgram = "consul-alerts";
-    description = "A highly available daemon for sending notifications and reminders based on Consul health checks";
+    description = "Highly available daemon for sending notifications and reminders based on Consul health checks";
     homepage = "https://github.com/AcalephStorage/consul-alerts";
     # As per README
     platforms = platforms.linux ++ platforms.freebsd ++ platforms.darwin;
