From: "mlyxshi" <mlyxdev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/ko/komari-agent/package.nix
Date: Thu, 07 Aug 2025 13:06:15 +0000
Message-ID: <431743.patch.bb7791a1df35@nixpkgs.nixlore.dev>
In-Reply-To: <431743@nixpkgs.nixlore.dev>
References: <431743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431743/commits/bb7791a1df3500ac014313b4b417d8dc8429efb5
X-GitHub-Login: mlyxshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ko/komari-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ko/komari-agent/package.nix b/pkgs/by-name/ko/komari-agent/package.nix
index 79907f4c3ec7..41213042c0f4 100644
--- a/pkgs/by-name/ko/komari-agent/package.nix
+++ b/pkgs/by-name/ko/komari-agent/package.nix
@@ -27,7 +27,7 @@ buildGoModule rec {
 
   meta = {
     homepage = "https://github.com/komari-monitor/komari-agent";
-    description = "A lightweight server probe for simple, efficient monitoring";
+    description = "Lightweight server probe for simple, efficient monitoring";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       mlyxshi
