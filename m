From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smpeg2: fix unstable version scheme
Date: Mon, 14 Sep 2026 13:40:34 +0000
Message-ID: <563215.patch.f5094fe66999@nixpkgs.nixlore.dev>
In-Reply-To: <563215@nixpkgs.nixlore.dev>
References: <563215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563215/commits/f5094fe66999b580bce4e5207fe88a6fd6926aac
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smpeg2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smpeg2/package.nix b/pkgs/by-name/sm/smpeg2/package.nix
index d0747e2c9abe..556ab6252f13 100644
--- a/pkgs/by-name/sm/smpeg2/package.nix
+++ b/pkgs/by-name/sm/smpeg2/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation {
   pname = "smpeg2";
-  version = "unstable-2022-05-26";
+  version = "2.0.0-unstable-2022-05-26";
 
   src = fetchFromGitHub {
     owner = "icculus";
