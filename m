From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_h2o:_2.3.0-rolling-2026-12-02_=E2=86=92_2.3.0-rolli?= =?utf-8?q?ng-2026-12-08?=
Date: Wed, 02 Dec 2026 08:05:52 +0000
Message-ID: <596475.patch.eb50b06d2d9e@nixpkgs.nixlore.dev>
In-Reply-To: <596475@nixpkgs.nixlore.dev>
References: <596475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596475/commits/eb50b06d2d9ec80cd878975ca0683657865a847e
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/h2/h2o/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/h2/h2o/package.nix b/pkgs/by-name/h2/h2o/package.nix
index 3a388fb4a61d..4b925779e24b 100644
--- a/pkgs/by-name/h2/h2o/package.nix
+++ b/pkgs/by-name/h2/h2o/package.nix
@@ -28,13 +28,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "h2o";
-  version = "2.3.0-rolling-2026-12-02";
+  version = "2.3.0-rolling-2026-12-08";
 
   src = fetchFromGitHub {
     owner = "h2o";
     repo = "h2o";
-    rev = "18a1f0f0d08eafc648af9373b088a364ed29e61b";
-    hash = "sha256-qKalxX1j1buoVHb+GxHvTk4ynNWCdZpHfyzZcZp7YQw=";
+    rev = "52a347613224200d184b8272815bc5fa8cdd5878";
+    hash = "sha256-iYJ+85C5moBdq97QjY6Wd3xEh+/p9FwBUaZtI+I+ITU=";
   };
 
   outputs = [
