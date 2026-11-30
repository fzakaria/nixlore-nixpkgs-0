From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] proton-vpn: 4.19.1 -> 4.20.0
Date: Mon, 30 Nov 2026 11:34:36 +0000
Message-ID: <595520.patch.14d78e8547c6@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520/commits/14d78e8547c641db3e86be1daa1918b730659c42
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn/linux.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn/linux.nix b/pkgs/by-name/pr/proton-vpn/linux.nix
index df4e4a991f0d..d82ef1301e1f 100644
--- a/pkgs/by-name/pr/proton-vpn/linux.nix
+++ b/pkgs/by-name/pr/proton-vpn/linux.nix
@@ -16,14 +16,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn";
-  version = "4.19.1";
+  version = "4.20.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-gtk-app";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9ROVI69ykbmc/o4X8T1wC0H9ij/6Vi+MN1/0leAbljU=";
+    hash = "sha256-r3vJSDZGCXVQlls0Wxjix7aMiTJ9l6EfwRlpMbJVing=";
   };
 
   nativeBuildInputs = [
