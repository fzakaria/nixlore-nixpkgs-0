From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] proton-vpn-cli: 1.0.2 -> 1.1.0
Date: Tue, 11 Aug 2026 15:29:15 +0000
Message-ID: <551532.patch.9cce74ff56c8@nixpkgs.nixlore.dev>
In-Reply-To: <551532@nixpkgs.nixlore.dev>
References: <551532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551532/commits/9cce74ff56c8d60f8df8f48b7fccb54c33b84879
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/pr/proton-vpn-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proton-vpn-cli/package.nix b/pkgs/by-name/pr/proton-vpn-cli/package.nix
index f43ce5ce9fca..7977b33191fd 100644
--- a/pkgs/by-name/pr/proton-vpn-cli/package.nix
+++ b/pkgs/by-name/pr/proton-vpn-cli/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "proton-vpn-cli";
-  version = "1.0.2";
+  version = "1.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ProtonVPN";
     repo = "proton-vpn-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iURCubeY/a4VcMK0sNnfAvuz0O7QBi/cYtlni1UqKfE=";
+    hash = "sha256-IUik3aLv1zuN72/Uc78NbChNHfIkbPky0Rr3i+Acz3w=";
   };
 
   nativeBuildInputs = [
@@ -37,9 +37,9 @@ python3Packages.buildPythonApplication (finalAttrs: {
     click
     dbus-fast
     packaging
-    proton-core
     proton-keyring-linux
     proton-vpn-api-core
+    proton-vpn-daemon
     proton-vpn-local-agent
     tabulate
   ];
