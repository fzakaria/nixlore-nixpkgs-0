From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.22.0 -> 0.23.0
Date: Sat, 28 Nov 2026 19:22:07 +0000
Message-ID: <594680.patch.771ef30fe067@nixpkgs.nixlore.dev>
In-Reply-To: <594680@nixpkgs.nixlore.dev>
References: <594680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594680/commits/771ef30fe067ab2b932c4a1da94ded1cd4284b51
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dandavison/delta/releases/tag/0.23.0
Diff: https://github.com/dandavison/delta/compare/0.22.0...0.23.0
---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 4641d4906185..cc50abf76fd2 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.22.0";
+  version = "0.23.0";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-3xaTEa0M6AZTXtzRcDL743gY4Aws3sJk0Idtw3K+5xw=";
+    hash = "sha256-RiiLQ6QIGMBR+9QhPwWbjkBtB7NiKJY+TrlxYtu48WU=";
   };
 
-  cargoHash = "sha256-3RfcS7A1RwMwc0inqn4aTpju+cU9u03qAPWzc7iIDTI=";
+  cargoHash = "sha256-p4T/Vz6A8MedrLcMHeqkhiiw8htl3tdMI6GzrgrVpUE=";
 
   nativeBuildInputs = [
     installShellFiles
