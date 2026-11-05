From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] readsb: 3.16.18 -> 3.16.21
Date: Thu, 05 Nov 2026 16:55:21 +0000
Message-ID: <583685.patch.bca21543a009@nixpkgs.nixlore.dev>
In-Reply-To: <583685@nixpkgs.nixlore.dev>
References: <583685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583685/commits/bca21543a009072d3f1e94e7c1de0df150da3d55
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/readsb/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/readsb/package.nix b/pkgs/by-name/re/readsb/package.nix
index 18418b488c09..1abd5f839b6f 100644
--- a/pkgs/by-name/re/readsb/package.nix
+++ b/pkgs/by-name/re/readsb/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "readsb";
-  version = "3.16.18";
+  version = "3.16.21";
 
   src = fetchFromGitHub {
     owner = "wiedehopf";
     repo = "readsb";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rRSvFvsa9ik6HWl5LIiVWfZkv5+yTwDxCFWDh2c3t0Q=";
+    hash = "sha256-oblO/tV+fUMI8VqYxsH5J56r6LxWocKTTVZTmqdqMX4=";
   };
 
   strictDeps = true;
