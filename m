From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce4-screenshooter: 1.11.3 -> 1.11.4
Date: Sun, 06 Dec 2026 15:37:18 +0000
Message-ID: <598350.patch.372527b01925@nixpkgs.nixlore.dev>
In-Reply-To: <598350@nixpkgs.nixlore.dev>
References: <598350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598350/commits/372527b01925de35a0ebe0a19eb9c1cae44da90b
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.xfce.org/apps/xfce4-screenshooter/-/compare/xfce4-screenshooter-1.11.3...xfce4-screenshooter-1.11.4
---
 pkgs/by-name/xf/xfce4-screenshooter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index c6165a7fc7d5..41017804d67b 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -27,14 +27,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xfce4-screenshooter";
-  version = "1.11.3";
+  version = "1.11.4";
 
   src = fetchFromGitLab {
     domain = "gitlab.xfce.org";
     owner = "apps";
     repo = "xfce4-screenshooter";
     tag = "xfce4-screenshooter-${finalAttrs.version}";
-    hash = "sha256-VN9j5Ieg3MZwhS4mE4LMRbQ5AM9F8O2n5lx/V0Qk0Po=";
+    hash = "sha256-DUsp+q1h4vurguaP8NRdqIIcfIFjgwiAUsXl5WFTPAk=";
   };
 
   strictDeps = true;
