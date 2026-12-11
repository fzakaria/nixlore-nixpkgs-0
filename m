From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] alephone-durandal: 20240510 -> 20260930
Date: Fri, 11 Dec 2026 11:43:08 +0000
Message-ID: <600745.patch.b0343a462a18@nixpkgs.nixlore.dev>
In-Reply-To: <600745@nixpkgs.nixlore.dev>
References: <600745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600745/commits/b0343a462a18788b9c3adfaf79cba2def127ab5a
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/al/alephone-durandal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alephone-durandal/package.nix b/pkgs/by-name/al/alephone-durandal/package.nix
index b247ba98f39f..cb9f6b09723c 100644
--- a/pkgs/by-name/al/alephone-durandal/package.nix
+++ b/pkgs/by-name/al/alephone-durandal/package.nix
@@ -3,13 +3,13 @@
 alephone.makeWrapper rec {
   pname = "durandal";
   desktopName = "Marathon-Durandal";
-  version = "20240510";
+  version = "20260930";
   icon = alephone.icons + "/marathon2.png";
 
   # nixpkgs-update: no auto update
   zip = fetchurl {
     url = "https://github.com/Aleph-One-Marathon/alephone/releases/download/release-${version}/Marathon2-${version}-Data.zip";
-    hash = "sha256-uoBl1/7XlXmMLqpk3tvme9w18q4Yh0WCrmqSzjGxNz0=";
+    hash = "sha256-owL5JdQfjsRuPrbJoAI4H9CvRRviGbKtZGujMtfROHo=";
   };
 
   meta = {
