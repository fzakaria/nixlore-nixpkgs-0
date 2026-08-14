From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libresplit: 0-unstable-2026-02-11 -> 0-unstable-2026-08-14
Date: Fri, 14 Aug 2026 15:16:41 +0000
Message-ID: <552676.patch.18e810ebea74@nixpkgs.nixlore.dev>
In-Reply-To: <552676@nixpkgs.nixlore.dev>
References: <552676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552676/commits/18e810ebea74d39f07b143c42f2085cd74e799d0
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresplit/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libresplit/package.nix b/pkgs/by-name/li/libresplit/package.nix
index adc7c021c474..7e11ec6dbb1f 100644
--- a/pkgs/by-name/li/libresplit/package.nix
+++ b/pkgs/by-name/li/libresplit/package.nix
@@ -7,6 +7,7 @@
   luajit,
   meson,
   ninja,
+  openssl,
   pkg-config,
   unstableGitUpdater,
   wrapGAppsHook3,
@@ -14,13 +15,13 @@
 
 stdenv.mkDerivation {
   pname = "libresplit";
-  version = "0-unstable-2026-02-11";
+  version = "0-unstable-2026-08-14";
 
   src = fetchFromGitHub {
     owner = "LibreSplit";
     repo = "LibreSplit";
-    rev = "f87a6829c9319acca907a39af4d391375a322713";
-    hash = "sha256-wcv4VkuVClc+yCe/o8hIQFO/mxF4NAB7et52SLOwgpk=";
+    rev = "2c7f6610519cb98c3a1529ab2383ae0cd50d5dea";
+    hash = "sha256-fU0ghAMXOeygKWZYPtwriw2qxGh+5pnF392+rxrIGqg=";
   };
 
   nativeBuildInputs = [
@@ -34,6 +35,7 @@ stdenv.mkDerivation {
     gtk3
     jansson
     luajit
+    openssl
   ];
 
   passthru.updateScript = unstableGitUpdater { };
