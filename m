From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotcut: 26.9.27 -> 26.10.30
Date: Sat, 31 Oct 2026 05:23:28 +0000
Message-ID: <581274.patch.e95f5a6b5158@nixpkgs.nixlore.dev>
In-Reply-To: <581274@nixpkgs.nixlore.dev>
References: <581274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581274/commits/e95f5a6b51583fd2709c8ee3a5adc255246bad32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotcut/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/shotcut/package.nix b/pkgs/by-name/sh/shotcut/package.nix
index d84a8f4eb9d2..6de37fcc34c6 100644
--- a/pkgs/by-name/sh/shotcut/package.nix
+++ b/pkgs/by-name/sh/shotcut/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "shotcut";
-  version = "26.9.27";
+  version = "26.10.30";
 
   src = fetchFromGitHub {
     owner = "mltframework";
     repo = "shotcut";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Cf0ZcrJGSQgQ6l08qTPeO9p25mz6S+73Piw/LWwNPK4=";
+    hash = "sha256-GXHDYK8x43gG+Yml0T1ww4wT6tUOoxjOB/jQzTb3qpo=";
   };
 
   nativeBuildInputs = [
