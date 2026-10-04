From: "Linus Karl" <linus@lotz.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] indi-3rdparty: 2.2.4 -> 2.2.5
Date: Sun, 04 Oct 2026 15:19:57 +0000
Message-ID: <570189.patch.0a3492142e9b@nixpkgs.nixlore.dev>
In-Reply-To: <570189@nixpkgs.nixlore.dev>
References: <570189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570189/commits/0a3492142e9b9ece73eeda48184b1bb5628fdbd5
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/astronomy/indilib/indi-3rdparty.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
index 1ec080945db4..d082c659f51d 100644
--- a/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
+++ b/pkgs/development/libraries/science/astronomy/indilib/indi-3rdparty.nix
@@ -41,13 +41,13 @@
 }:
 
 let
-  thirdparty_version = "2.2.4";
+  thirdparty_version = "2.2.5";
   fxload = libusb1.override { withExamples = true; };
   src-3rdparty = fetchFromGitHub {
     owner = "indilib";
     repo = "indi-3rdparty";
     rev = "v${thirdparty_version}";
-    hash = "sha256-knmu+ARLvbEQqRfwXYogYkfD8j5QCKy4V8YMIeEjMbU=";
+    hash = "sha256-q7S+PIiU2Pil+qCD/Wuz6DR+mEIN4b99vxq2ZclX15o=";
   };
 
   buildIndi3rdParty =
