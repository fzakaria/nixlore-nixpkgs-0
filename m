From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_h2o:_2.3.0-rolling-2026-11-14_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-12-02?=
Date: Tue, 08 Dec 2026 11:31:47 +0000
Message-ID: <599200.patch.2606dc21570b@nixpkgs.nixlore.dev>
In-Reply-To: <599200@nixpkgs.nixlore.dev>
References: <599200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599200/commits/2606dc21570b164e70982eb334fc1d4449d581eb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9e8f1c718c130149c9f691e4b1ef33f466487687)
---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 53e673cf7aa7..3a388fb4a61d 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-11-14";
+  version = "2.3.0-rolling-2026-12-02";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "d3e43fcf00c3e6b17826b95d2d362d646185918a";
-    hash = "sha256-XUiAVTLavgv7uJef9c/zYUzG9DzNdTD4epmaTdF1FPs=";
+    rev = "18a1f0f0d08eafc648af9373b088a364ed29e61b";
+    hash = "sha256-qKalxX1j1buoVHb+GxHvTk4ynNWCdZpHfyzZcZp7YQw=";
   };
 
   outputs = [
