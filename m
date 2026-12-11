From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] alephone-marathon: 20240510 -> 20260930
Date: Fri, 11 Dec 2026 11:43:07 +0000
Message-ID: <600745.patch.973e973438f1@nixpkgs.nixlore.dev>
In-Reply-To: <600745@nixpkgs.nixlore.dev>
References: <600745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600745/commits/973e973438f1058251d177375e46f5807af95d9b
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-marathon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alephone-marathon/package.nix b/pkgs/by-name/al/alephone-marathon/package.nix
index 7075e0104457..c83746cf0b57 100644
--- a/pkgs/by-name/al/alephone-marathon/package.nix
+++ b/pkgs/by-name/al/alephone-marathon/package.nix
@@ -3,13 +3,13 @@
 alephone.makeWrapper rec {
   pname = "marathon";
   desktopName = "Marathon";
-  version = "20240510";
+  version = "20260930";
   icon = alephone.icons + "/marathon.png";
 
   # nixpkgs-update: no auto update
   zip = fetchurl {
     url = "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/Marathon-${version}-Data.zip";
-    hash = "sha256-shZ82e7veaaT/petxDQ8Fd7YtJPmTgxSCStf0kGfrFs=";
+    hash = "sha256-1Zjar34wDfbHCX5gO31oMHxKLKZkiMvkNs2I1d4j+E4=";
   };
 
   meta = {
