From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: 0.20.1 -> 0.21.1
Date: Thu, 19 Nov 2026 03:14:09 +0000
Message-ID: <590208.patch.4fb22fddd536@nixpkgs.nixlore.dev>
In-Reply-To: <590208@nixpkgs.nixlore.dev>
References: <590208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590208/commits/4fb22fddd536a4898c71ef2b16806d451944765f
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dandavison/delta/compare/0.20.1...0.21.1
Changelog: https://github.com/dandavison/delta/releases/tag/0.21.1

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/de/delta/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 26f313f5c080..9f7a6969aef0 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -16,16 +16,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "delta";
-  version = "0.20.1";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "dandavison";
     repo = "delta";
     tag = finalAttrs.version;
-    hash = "sha256-p/vYclCifRzk8ockxT5k1zBCBL+eF4oldhD3lTvy2EA=";
+    hash = "sha256-ngDvhqttASs0t6gbeZd7mIL0U/ASUf1zJDwtSoWRrQE=";
   };
 
-  cargoHash = "sha256-YjmYeSRt9X/+PROEGg3pBQ1IRnNuwziZ30bA/nKqbWc=";
+  cargoHash = "sha256-yh3r/AbnXsfScsV9CH7MzBbu1DEUWr1JtlOab54I47M=";
 
   nativeBuildInputs = [
     installShellFiles
