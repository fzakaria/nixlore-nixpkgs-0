From: "contrafiat" <aron.gahagan@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] onlyoffice-desktopeditors: 9.1.0 -> 9.4.0
Date: Mon, 12 Oct 2026 21:59:56 +0000
Message-ID: <573403.patch.59ffb2fb5e8a@nixpkgs.nixlore.dev>
In-Reply-To: <573403@nixpkgs.nixlore.dev>
References: <573403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573403/commits/59ffb2fb5e8a43b47e2711c59911377831de8799
X-GitHub-Login: contrafiat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index eb871877103f..4aa26c9a03ba 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -94,11 +94,11 @@ let
 
   derivation = stdenv.mkDerivation rec {
     pname = "onlyoffice-desktopeditors";
-    version = "9.1.0";
+    version = "9.4.0";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-D36E7hYCTJ9Lw9XnB8nxMGMJDJRhM+K+bviuM9uuzhk=";
+      hash = "sha256-QnFDToG+QrFVn9mJ0kv21BNILyeNxqXjKCAqT8Ghhkk=";
     };
 
     nativeBuildInputs = [
