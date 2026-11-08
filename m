From: =?utf-8?q?Christian_K=C3=B6gler?= <ck3d@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vdrPlugins.nopacity: 1.1.20 -> 1.2.2
Date: Sun, 08 Nov 2026 21:47:22 +0000
Message-ID: <585136.patch.63af904b669a@nixpkgs.nixlore.dev>
In-Reply-To: <585136@nixpkgs.nixlore.dev>
References: <585136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585136/commits/63af904b669adcbeba6c26e220575f7d8775b25c
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vd/vdr/nopacity/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vd/vdr/nopacity/default.nix b/pkgs/by-name/vd/vdr/nopacity/default.nix
index 42277dca5f75..3d979bbf19a0 100644
--- a/pkgs/by-name/vd/vdr/nopacity/default.nix
+++ b/pkgs/by-name/vd/vdr/nopacity/default.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation rec {
   pname = "vdr-skin-nopacity";
-  version = "1.1.20";
+  version = "1.2.2";
 
   src = fetchFromGitLab {
     repo = "SkinNopacity";
     owner = "kamel5";
-    hash = "sha256-50oCb9xixPQEwv3Ni1UUmmWVzky/MTvZaqSUczhsHWc=";
+    hash = "sha256-XkuppNH95dJB6ATQumzT/YtoYN/k7fhnveX/diPrZGg=";
     tag = version;
   };
 
