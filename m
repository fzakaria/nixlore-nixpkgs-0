From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] alephone-infinity: 20240510 -> 20260930
Date: Fri, 11 Dec 2026 11:43:09 +0000
Message-ID: <600745.patch.8c13cfed55b8@nixpkgs.nixlore.dev>
In-Reply-To: <600745@nixpkgs.nixlore.dev>
References: <600745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600745/commits/8c13cfed55b811399ec128ef756368b3a71dc553
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-infinity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alephone-infinity/package.nix b/pkgs/by-name/al/alephone-infinity/package.nix
index 139924feaabf..8c29a5375cb7 100644
--- a/pkgs/by-name/al/alephone-infinity/package.nix
+++ b/pkgs/by-name/al/alephone-infinity/package.nix
@@ -3,13 +3,13 @@
 alephone.makeWrapper rec {
   pname = "marathon-infinity";
   desktopName = "Marathon-Infinity";
-  version = "20240510";
+  version = "20260930";
   icon = alephone.icons + "/marathon-infinity.png";
 
   # nixpkgs-update: no auto update
   zip = fetchurl {
     url = "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/MarathonInfinity-${version}-Data.zip";
-    hash = "sha256-+FPym4Avqzyo4cZtfYPHXCS+q21+g9AIdKOImkd/UjU=";
+    hash = "sha256-eChoxd52Xo/FGboIoJNWYkdl8d939i5XECPwp2hYtWM=";
   };
 
   meta = {
