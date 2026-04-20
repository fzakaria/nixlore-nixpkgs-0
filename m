From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] sabnzbd: switch to `_7zz`
Date: Mon, 20 Apr 2026 18:54:27 +0000
Message-ID: <511832.patch.c7ae8e6b3347@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/c7ae8e6b3347d40210f8a57d97f847531f98738f
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sabnzbd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/sabnzbd/package.nix b/pkgs/by-name/sa/sabnzbd/package.nix
index beb1d0e3f71e..b2ddec57f96f 100644
--- a/pkgs/by-name/sa/sabnzbd/package.nix
+++ b/pkgs/by-name/sa/sabnzbd/package.nix
@@ -8,7 +8,7 @@
   par2cmdline-turbo,
   unzip,
   unrar,
-  p7zip,
+  _7zz,
   util-linux,
   makeWrapper,
   nixosTests,
@@ -68,7 +68,7 @@ let
     par2cmdline-turbo
     unrar
     unzip
-    p7zip
+    _7zz
     util-linux
   ];
 in
