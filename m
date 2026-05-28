From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] losslesscut: build against electron_42
Date: Thu, 28 May 2026 23:08:10 +0000
Message-ID: <525383.patch.850872b2d149@nixpkgs.nixlore.dev>
In-Reply-To: <525383@nixpkgs.nixlore.dev>
References: <525383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525383/commits/850872b2d149c13370dab45dcac2d33f615802c9
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

electron_39 is EOL.

electron_40 also works; didn't try electron_41.
---
 pkgs/by-name/lo/losslesscut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lo/losslesscut/package.nix b/pkgs/by-name/lo/losslesscut/package.nix
index f5f0e59e673f..3aba1df4368f 100644
--- a/pkgs/by-name/lo/losslesscut/package.nix
+++ b/pkgs/by-name/lo/losslesscut/package.nix
@@ -4,7 +4,7 @@
   stdenv,
   yarn-berry_4,
   nodejs_24,
-  electron_39,
+  electron_42,
   makeWrapper,
   ffmpeg-headless,
   copyDesktopItems,
@@ -15,7 +15,7 @@
 let
   yarn-berry = yarn-berry_4;
   nodejs = nodejs_24;
-  electron = electron_39;
+  electron = electron_42;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "losslesscut";
