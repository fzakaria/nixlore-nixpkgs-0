From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iprange: 1.0.4 -> 2.0.0
Date: Sat, 04 Apr 2026 19:53:34 +0000
Message-ID: <506730.patch.c5ae960c3467@nixpkgs.nixlore.dev>
In-Reply-To: <506730@nixpkgs.nixlore.dev>
References: <506730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506730/commits/c5ae960c34675d2d76591b8304269d6ef38d9c90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/firehol/iprange.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/firehol/iprange.nix b/pkgs/applications/networking/firehol/iprange.nix
index 02ccc9bfb4d4..dffbe5da3fde 100644
--- a/pkgs/applications/networking/firehol/iprange.nix
+++ b/pkgs/applications/networking/firehol/iprange.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "iprange";
-  version = "1.0.4";
+  version = "2.0.0";
 
   src = fetchurl {
     url = "https://github.com/firehol/iprange/releases/download/v${version}/iprange-${version}.tar.xz";
-    sha256 = "0rymw4ydn09dng34q4g5111706fyppzs2gd5br76frgvfj4x2f71";
+    sha256 = "sha256-VJFhSZV0ugGy3VZFLKIslPHvTMGAAaNYtRm1gAzxCTw=";
   };
 
   meta = {
