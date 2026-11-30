From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] proton-vpn-cli: 1.1.0 -> 1.1.2
Date: Mon, 30 Nov 2026 11:34:37 +0000
Message-ID: <595520.patch.d6bfef36aa74@nixpkgs.nixlore.dev>
In-Reply-To: <595520@nixpkgs.nixlore.dev>
References: <595520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595520/commits/d6bfef36aa7450fcd9a5e44b854bc90aa8fe2da0
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proton-vpn-cli/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn-cli/package.nix b/pkgs/by-name/pr/proton-vpn-cli/package.nix
index 7977b33191fd..4a6e94094421 100644
--- a/pkgs/by-name/pr/proton-vpn-cli/package.nix
+++ b/pkgs/by-name/pr/proton-vpn-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn-cli";
-  version = "1.1.0";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IUik3aLv1zuN72/Uc78NbChNHfIkbPky0Rr3i+Acz3w=";
+    hash = "sha256-sfISii4UJPx639rJBOkiX4sv+NQmY0zqw1om2tfOb6A=";
   };
 
   nativeBuildInputs = [
@@ -40,7 +40,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     proton-keyring-linux
     proton-vpn-api-core
     proton-vpn-daemon
-    proton-vpn-local-agent
     tabulate
   ];
 
