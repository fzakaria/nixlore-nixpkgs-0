From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xenia-canary: 0-unstable-2025-12-25 -> 0-unstable-2025-12-30
Date: Thu, 01 Jan 2026 06:23:12 +0000
Message-ID: <475806.patch.af35da587bdf@nixpkgs.nixlore.dev>
In-Reply-To: <475806@nixpkgs.nixlore.dev>
References: <475806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475806/commits/af35da587bdf1a99c329f1937aee2066b3d02135
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 59a284b2e513..7a128276a8d8 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -19,14 +19,14 @@
 }:
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2025-12-25";
+  version = "0-unstable-2025-12-30";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "c42aeacf2518b7001d9192b555247503fd314869";
-    hash = "sha256-ztiqkjFIvMQrm+sRb3MDrjMdkPyYJd6Z5+hAbsc55pg=";
+    rev = "53c0178766f3370794bd123ee5634702d40f6e44";
+    hash = "sha256-zZY+490yHHRga1O2VI0Mtc7gS95Nj82Igbh4TrMnf5Q=";
   };
 
   dontConfigure = true;
