From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chameleon-cli: 2.2.0-unstable-2026-10-07 -> 2.3.0-unstable-2026-11-11
Date: Wed, 28 Oct 2026 08:31:57 +0000
Message-ID: <579969.patch.db667ca5f339@nixpkgs.nixlore.dev>
In-Reply-To: <579969@nixpkgs.nixlore.dev>
References: <579969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579969/commits/db667ca5f339ef79425dcf2e7d090b00b3134d8e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chameleon-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chameleon-cli/package.nix b/pkgs/by-name/ch/chameleon-cli/package.nix
index 4cad0b1631ce..e78887d30743 100644
--- a/pkgs/by-name/ch/chameleon-cli/package.nix
+++ b/pkgs/by-name/ch/chameleon-cli/package.nix
@@ -23,14 +23,14 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "chameleon-cli";
-  version = "2.2.0-unstable-2026-10-07";
+  version = "2.3.0-unstable-2026-11-11";
 
   src = fetchFromGitHub {
     owner = "RfidResearchGroup";
     repo = "ChameleonUltra";
-    rev = "5c99d4a39b424cc67ae82bbcfc8ba5ec8f69bf9c";
+    rev = "6009a5fb8adbb92d3efb548eaac9e501bd179801";
     rootDir = "software";
-    hash = "sha256-ga5o6sEbeDca7xlNQoSgrO55A2jUwEOQh/jnHdmyC1k=";
+    hash = "sha256-HWBSKKpdl3GcGkU2BjBAwoonJ42V9XDXtS7knEL3f0U=";
   };
 
   postPatch = ''
