From: "andre4ik3" <andre4ik3@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apparency: 2.2 -> 2.3
Date: Tue, 09 Sep 2025 07:04:27 +0000
Message-ID: <441395.patch.72861fa28179@nixpkgs.nixlore.dev>
In-Reply-To: <441395@nixpkgs.nixlore.dev>
References: <441395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441395/commits/72861fa281794acc46fabc812db909b5af48503e
X-GitHub-Login: andre4ik3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/apparency/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/apparency/package.nix b/pkgs/by-name/ap/apparency/package.nix
index 216ea055a97b..969315160524 100644
--- a/pkgs/by-name/ap/apparency/package.nix
+++ b/pkgs/by-name/ap/apparency/package.nix
@@ -6,17 +6,17 @@
 }:
 
 let
-  snapshot = "20250105225747";
+  snapshot = "20250820092243";
 in
 stdenv.mkDerivation {
   pname = "apparency";
-  version = "2.2";
+  version = "2.3";
 
   src = fetchurl {
     # Use externally archived download URL because
     # upstream does not provide stable URLs for versioned releases
     url = "https://web.archive.org/web/${snapshot}/https://www.mothersruin.com/software/downloads/Apparency.dmg";
-    hash = "sha256-nktNbyJOXDydQPwb43Uq3nQv65XcwrqZTKu5OCcLyfU=";
+    hash = "sha256-QaP7Ll5ZK0QVHPFzDPmV8rd0XmY3Ie0VPBDXJEDMECU=";
   };
 
   nativeBuildInputs = [ undmg ];
