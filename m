From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roswell: 26.10.117 -> 26.10.119
Date: Fri, 23 Oct 2026 11:04:01 +0000
Message-ID: <577761.patch.5d8f0ad9a60f@nixpkgs.nixlore.dev>
In-Reply-To: <577761@nixpkgs.nixlore.dev>
References: <577761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577761/commits/5d8f0ad9a60fb381e8cc92a4dbe5c1134398919a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roswell/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ro/roswell/package.nix b/pkgs/by-name/ro/roswell/package.nix
index 69aae4ad7820..83424ae43bdc 100644
--- a/pkgs/by-name/ro/roswell/package.nix
+++ b/pkgs/by-name/ro/roswell/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "roswell";
-  version = "26.10.117";
+  version = "26.10.119";
 
   src = fetchFromGitHub {
     owner = "roswell";
     repo = "roswell";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JPiBhwePHuYRZEPI+Od1rSLnOLyqnSsBFB4qFTHx5QM=";
+    hash = "sha256-TIFH1vL1cTMAUF2tq3I5SxBPF+ry6Pc3Z5QPDOcEL6w=";
   };
 
   patches = [
