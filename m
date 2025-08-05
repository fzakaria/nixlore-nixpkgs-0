From: "Jacob Birkett" <jacob@birkett.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] onlyoffice-desktopeditors: 9.0.0 -> 9.0.4
Date: Tue, 05 Aug 2025 01:45:20 +0000
Message-ID: <431070.patch.2f3acb0f3369@nixpkgs.nixlore.dev>
In-Reply-To: <431070@nixpkgs.nixlore.dev>
References: <431070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431070/commits/2f3acb0f33692bf7d31e4ad786b61d7b3a5613a5
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../on/onlyoffice-desktopeditors-unwrapped/package.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
index 3b6db9f783a1..21f091893462 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors-unwrapped/package.nix
@@ -70,11 +70,11 @@ stdenv.mkDerivation (
   in
   {
     pname = "onlyoffice-desktopeditors";
-    version = "9.0.0";
+    version = "9.0.4";
     minor = null;
     src = fetchurl {
       url = "https://github.com/ONLYOFFICE/DesktopEditors/releases/download/v${version}/onlyoffice-desktopeditors_amd64.deb";
-      hash = "sha256-mGjFFuuplGINgjuIEHoO3AO4ppkum1lifj5ukbfWWS8=";
+      hash = "sha256-wO4t9lE7gHmu41/Q2lYHVZu/oFwaBLY2BndomaFdYho=";
     };
 
     nativeBuildInputs = [
