From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.zeromq: 1.5.7 -> 1.5.8
Date: Wed, 29 Jul 2026 10:47:51 +0000
Message-ID: <547050.patch.2729c52beb97@nixpkgs.nixlore.dev>
In-Reply-To: <547050@nixpkgs.nixlore.dev>
References: <547050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547050/commits/2729c52beb978136169e1edb9c9e6f3253777744
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/zeromq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/zeromq/default.nix b/pkgs/development/octave-modules/zeromq/default.nix
index 0b2a62bed93c..3f3c00852239 100644
--- a/pkgs/development/octave-modules/zeromq/default.nix
+++ b/pkgs/development/octave-modules/zeromq/default.nix
@@ -10,13 +10,13 @@
 
 buildOctavePackage rec {
   pname = "zeromq";
-  version = "1.5.7";
+  version = "1.5.8";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "octave-zeromq";
     tag = "release-${version}";
-    sha256 = "sha256-2n/Cc4E/qYeN5Ku+Lmg/UCJhiYNbXkFIY8s4/SP2J+Y=";
+    sha256 = "sha256-6mDjOYbh5bFagEM+7otiF1I9iOqPklf0y02+vjCLYIs=";
   };
 
   preAutoreconf = ''
