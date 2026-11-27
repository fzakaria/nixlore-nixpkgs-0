From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mozcdic-ut-personal-names: 0-unstable-2026-10-02 -> 0-unstable-2026-11-03
Date: Fri, 27 Nov 2026 03:16:59 +0000
Message-ID: <593951.patch.b0966ea7c142@nixpkgs.nixlore.dev>
In-Reply-To: <593951@nixpkgs.nixlore.dev>
References: <593951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593951/commits/b0966ea7c142b618389661cad2b3dc512ac0c773
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
index cb3c2be69bff..de3edcbf0680 100644
--- a/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
+++ b/pkgs/by-name/mo/mozcdic-ut-personal-names/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation {
   pname = "mozcdic-ut-personal-names";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-11-03";
 
   src = fetchFromGitHub {
     owner = "utuhiro78";
     repo = "mozcdic-ut-personal-names";
-    rev = "b557dd4c1548cc7c2164d5f8b14170c40cbb6f81";
-    hash = "sha256-/Qwt6WvNR6EVYpMXcmEpdORa39mksllI/6oVDahgAVE=";
+    rev = "3da38e0187c5db754c420a5733ae95640652323c";
+    hash = "sha256-EWzhuX/v/M25HSQbJrX2MwQ8rmJCu34kFPFkAZB+ZGk=";
   };
 
   installPhase = ''
