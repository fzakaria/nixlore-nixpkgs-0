From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-analogue-clock-applet: 2.2-unstable-2026-01-13 -> 2.3
Date: Tue, 10 Feb 2026 16:57:20 +0000
Message-ID: <489141.patch.36b4d4146e50@nixpkgs.nixlore.dev>
In-Reply-To: <489141@nixpkgs.nixlore.dev>
References: <489141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489141/commits/36b4d4146e50bae258045d340343d107f504d4d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no change in src hash because v2.3 points exactly to 22b04fae.
---
 pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
index 67a757efa13d..f13a546fcc25 100644
--- a/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
+++ b/pkgs/by-name/bu/budgie-analogue-clock-applet/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-analogue-clock-applet";
-  version = "2.2-unstable-2026-01-13";
+  version = "2.3";
 
   src = fetchFromGitHub {
     owner = "samlane-ma";
     repo = "analogue-clock-applet";
-    rev = "22b04faeea8f95eb83ad96ae89529560811d76d9";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-8ZFExgE1aJ8XN4+ugSzI34UjdPHbtbhJ+3xetcLZ6sg=";
   };
 
