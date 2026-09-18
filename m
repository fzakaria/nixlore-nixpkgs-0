From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kbdd: fix unstable version scheme
Date: Fri, 18 Sep 2026 14:38:53 +0000
Message-ID: <564613.patch.3c1ddca094ee@nixpkgs.nixlore.dev>
In-Reply-To: <564613@nixpkgs.nixlore.dev>
References: <564613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564613/commits/3c1ddca094ee312ba37917762278862782fab44a
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kb/kbdd/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/kb/kbdd/package.nix b/pkgs/by-name/kb/kbdd/package.nix
index 1142fe4d4376..78826e4ea752 100644
--- a/pkgs/by-name/kb/kbdd/package.nix
+++ b/pkgs/by-name/kb/kbdd/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "kbdd";
-  version = "unstable-2025-08-10";
+  version = "0.7.1-unstable-2025-08-10";
 
   src = fetchFromGitHub {
     owner = "qnikst";
