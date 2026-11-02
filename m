From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octavePackages.control: 4.2.3 -> 4.3.0
Date: Mon, 02 Nov 2026 19:56:24 +0000
Message-ID: <582382.patch.4077619f7b49@nixpkgs.nixlore.dev>
In-Reply-To: <582382@nixpkgs.nixlore.dev>
References: <582382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582382/commits/4077619f7b494c75a55330efe4ee853adba767a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/octave-modules/control/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/octave-modules/control/default.nix b/pkgs/development/octave-modules/control/default.nix
index 195c04de2d65..596fd429da60 100644
--- a/pkgs/development/octave-modules/control/default.nix
+++ b/pkgs/development/octave-modules/control/default.nix
@@ -11,14 +11,14 @@
 
 buildOctavePackage rec {
   pname = "control";
-  version = "4.2.3";
+  version = "4.3.0";
 
   src = fetchFromGitHub {
     owner = "gnu-octave";
     repo = "pkg-control";
     tag = "${pname}-${version}";
     fetchSubmodules = true;
-    hash = "sha256-go7ylTl1jitLwVo5ozi2hjUKFjOCnHOasRM4/EqqAaw=";
+    hash = "sha256-ONmQXTZYxRvwIS/qibsAb3BHsEQAinRr43YAbWyDfg4=";
   };
 
   # Running autoreconfHook inside the src directory fixes a compile issue about
