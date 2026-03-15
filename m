From: "Gustlik501" <sevcnikar.gregor2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cwal: 0.5.0 -> 0.7.0
Date: Sun, 15 Mar 2026 19:43:14 +0000
Message-ID: <500188.patch.25c245f927b6@nixpkgs.nixlore.dev>
In-Reply-To: <500188@nixpkgs.nixlore.dev>
References: <500188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500188/commits/25c245f927b62369bf4676eb45c8ab4c22349867
X-GitHub-Login: Gustlik501
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cw/cwal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index 735389d07b62..38201bede418 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "cwal";
-  version = "0.5.0";
+  version = "0.7.0";
 
   src = fetchFromGitHub {
     owner = "nitinbhat972";
     repo = "cwal";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ky7ng6yxa8aMKRjjSHzWU6UC4QfeOdS+/rQ3eA/wRPE=";
+    hash = "sha256-2COw5YBa16XzB4h5dfTLDF6LYjb10UC3+hCgTavnnVo=";
   };
 
   strictDeps = true;
