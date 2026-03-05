From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] freerdp: 3.22.0 -> 3.23.0
Date: Thu, 05 Mar 2026 23:37:45 +0000
Message-ID: <497020.patch.58cc4700f43d@nixpkgs.nixlore.dev>
In-Reply-To: <497020@nixpkgs.nixlore.dev>
References: <497020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497020/commits/58cc4700f43db7f441f48621479c541def9d7baf
X-GitHub-Login: paperdigits
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freerdp.com/2026/02/25/3_23_0-release

Fixes:
* CVE-2026-26271 / https://github.com/NixOS/nixpkgs/issues/494703
* CVE-2026-26965 / https://github.com/NixOS/nixpkgs/issues/494702
* CVE-2026-26955 / https://github.com/NixOS/nixpkgs/issues/494699
* CVE-2026-27951 / https://github.com/NixOS/nixpkgs/issues/494712
* CVE-2026-25952 / https://github.com/NixOS/nixpkgs/issues/494700
* CVE-2026-26986 / https://github.com/NixOS/nixpkgs/issues/494708
* CVE-2026-25997 / https://github.com/NixOS/nixpkgs/issues/494710
* CVE-2026-25953 / https://github.com/NixOS/nixpkgs/issues/494706
* CVE-2026-25955 / https://github.com/NixOS/nixpkgs/issues/494705
* CVE-2026-25959 / https://github.com/NixOS/nixpkgs/issues/494701
* CVE-2026-25942 / https://github.com/NixOS/nixpkgs/issues/494697
* CVE-2026-27015 / https://github.com/NixOS/nixpkgs/issues/494709
* CVE-2026-25954 / https://github.com/NixOS/nixpkgs/issues/494704
* CVE-2026-25941 / https://github.com/NixOS/nixpkgs/issues/494698
* CVE-2026-27950 / https://github.com/NixOS/nixpkgs/issues/494696

(cherry picked from commit 5b217270d64f53be6a79eae2479d38751ee52d0f)
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 5e28584f2659..6b57a995f0de 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -70,13 +70,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.22.0";
+  version = "3.23.0";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     rev = finalAttrs.version;
-    hash = "sha256-cJFY0v2zvbaKVINOKVZGvLozwgD7kf2ffVU9EGYBMGQ=";
+    hash = "sha256-WGuRnNwcvxwIudSzPoJB4BmaTLHKU7bsZkgWmzJPLSQ=";
   };
 
   postPatch = ''
