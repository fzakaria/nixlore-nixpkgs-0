From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shotman: 0.4.7 -> 0.4.10
Date: Tue, 05 Aug 2025 00:46:26 +0000
Message-ID: <431064.patch.bf5a68e0bead@nixpkgs.nixlore.dev>
In-Reply-To: <431064@nixpkgs.nixlore.dev>
References: <431064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431064/commits/bf5a68e0beaddf8d15bd7a8d9a5bc02aa915cb67
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/shotman/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shotman/package.nix b/pkgs/by-name/sh/shotman/package.nix
index 69ba71e325a5..255f30406a51 100644
--- a/pkgs/by-name/sh/shotman/package.nix
+++ b/pkgs/by-name/sh/shotman/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "shotman";
-  version = "0.4.7";
+  version = "0.4.10";
 
   src = fetchFromSourcehut {
     owner = "~whynothugo";
     repo = "shotman";
     rev = "v${version}";
-    hash = "sha256-kf/qloCaptxPzPEgd8fkzTfgqsI/PC3KJfHpBQWadjQ=";
+    hash = "sha256-j9HNqRJnGiy720uS0zC6Tt1WjF4b6+XqPEMTqTEOD6w=";
   };
 
-  cargoHash = "sha256-ZL0dKvCX/cvMzJi05qPULlwWuUcXH/bY84sDH67UFHg=";
+  cargoHash = "sha256-+PpNf79yz5e5Mr6HAqE9Wg/0S8JO4rWrMT7JtQYAWPs=";
 
   nativeBuildInputs = [
     pkg-config
