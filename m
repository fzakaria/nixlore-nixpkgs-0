From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2026-02-15 -> 0.4.0-unstable-2026-02-19
Date: Tue, 24 Feb 2026 01:48:40 +0000
Message-ID: <493518.patch.f6e89c6e6e6f@nixpkgs.nixlore.dev>
In-Reply-To: <493518@nixpkgs.nixlore.dev>
References: <493518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493518/commits/f6e89c6e6e6f1a172927e65c612faeb1547e27aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 3a00a79ba3f2..b9d8a50804ed 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2026-02-15";
+  version = "0.4.0-unstable-2026-02-19";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "304236906f680ab9d2d951d33f9eabd343448a88";
-    hash = "sha256-tVwby2gpnfzsKzCUdCZbSbxmbxRmjnm4ek/S5n3Gk5U=";
+    rev = "1467519e792e8ebcc9a33dc40df0b2e273ce9a53";
+    hash = "sha256-hUcuWanQEsDhwpN0UrPpnfn8ff+o5KZr7hgl54CmWSI=";
   };
 
   nativeBuildInputs = [
