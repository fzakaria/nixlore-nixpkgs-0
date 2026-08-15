From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gambit-unstable: unstable-2023-12-04 -> 4.9.8-unstable-2026-08-15
Date: Sat, 15 Aug 2026 23:10:08 +0000
Message-ID: <553149.patch.97970e5e04e7@nixpkgs.nixlore.dev>
In-Reply-To: <553149@nixpkgs.nixlore.dev>
References: <553149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553149/commits/97970e5e04e7b2631a7593645979ad4c64656343
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/gambit/unstable.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/gambit/unstable.nix b/pkgs/development/compilers/gambit/unstable.nix
index e1cfebb14700..01a072bc0c99 100644
--- a/pkgs/development/compilers/gambit/unstable.nix
+++ b/pkgs/development/compilers/gambit/unstable.nix
@@ -5,16 +5,16 @@
 }:
 
 callPackage ./build.nix rec {
-  version = "unstable-2023-12-04";
-  git-version = "4.9.5-84-g6b19d0c9";
-  stampYmd = 20231204;
-  stampHms = 204859;
-  rev = "6b19d0c9084341306bbb7d6895321090a82988a0";
+  version = "4.9.8-unstable-2026-08-15";
+  git-version = "v4.9.8-3-g2c1accee";
+  stampYmd = 20260815;
+  stampHms = 191450;
+  rev = "2c1acceed6ccf1895d9aaf9b03c7a836ce2cc59d";
   src = fetchFromGitHub {
     owner = "gambit";
     repo = "gambit";
     inherit rev;
-    sha256 = "0njcz9krak8nfyk3x6bc6m1rixzsjc1fyzhbz2g3aq5v8kz9mkl5";
+    hash = "sha256-VYt7eH4c3CA66a3InF2EJ9vzkeJMpvN4WZjNW4tQlAM=";
   };
   gambit-params = gambit-support.unstable-params;
 }
