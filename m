From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piday25: 0-unstable-2026-03-18 -> 0-unstable-2026-03-19
Date: Thu, 19 Mar 2026 19:10:10 +0000
Message-ID: <501391.patch.2a9e33253028@nixpkgs.nixlore.dev>
In-Reply-To: <501391@nixpkgs.nixlore.dev>
References: <501391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501391/commits/2a9e33253028f9233b407bdfd34e2cc8c51788d6
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piday25/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piday25/package.nix b/pkgs/by-name/pi/piday25/package.nix
index 4c10f40f9a2e..377f3b48ef7f 100644
--- a/pkgs/by-name/pi/piday25/package.nix
+++ b/pkgs/by-name/pi/piday25/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage {
   pname = "piday25";
-  version = "0-unstable-2026-03-18";
+  version = "0-unstable-2026-03-19";
 
   src = fetchFromGitHub {
     owner = "elkasztano";
     repo = "piday25";
-    rev = "3fdeb37e33572c0924fc8f23a62824df8f6a9496";
-    hash = "sha256-iNc6NUEekk793j3Ob02H9NB4SH1anYsWzixr8OiglOE=";
+    rev = "c5220bba1b22468d4ce3b93343132731c4138115";
+    hash = "sha256-vmk2A3IW9lwRBg4xXTlNgF7b8S/+AciJY+FUhwdzgQ0=";
   };
 
   cargoHash = "sha256-3uztB5/VevFyEz3S+VlAUPgDrNDJcwaTnHuXXYAX+MY=";
