From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperfine: 1.20.0 -> 1.21.0
Date: Tue, 06 Oct 2026 22:26:09 +0000
Message-ID: <571090.patch.055690a6dca1@nixpkgs.nixlore.dev>
In-Reply-To: <571090@nixpkgs.nixlore.dev>
References: <571090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571090/commits/055690a6dca1f522b472945614b64f298cec4a60
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/sharkdp/hyperfine/blob/v1.21.0/CHANGELOG.md
---
 pkgs/by-name/hy/hyperfine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyperfine/package.nix b/pkgs/by-name/hy/hyperfine/package.nix
index ca160b11d163..5429f655f1cc 100644
--- a/pkgs/by-name/hy/hyperfine/package.nix
+++ b/pkgs/by-name/hy/hyperfine/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyperfine";
-  version = "1.20.0";
+  version = "1.21.0";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "hyperfine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ee889Fx2Mi2005SrlcKc7TwG8ZIpTqisfLebXYadvSg=";
+    hash = "sha256-END6Zn5v/mfww/hg+VW76YCzQn/NJA3wJIFNMs8Mq1E=";
   };
 
-  cargoHash = "sha256-0e6QDVv//WQtfvrJj6jW1sEz7jFv3VC6UKLvclyytLs=";
+  cargoHash = "sha256-cEEuQKYPJRm/QGv028jYKB6T1D1ETxFvOcOkmZaiLIY=";
 
   nativeBuildInputs = [ installShellFiles ];
 
