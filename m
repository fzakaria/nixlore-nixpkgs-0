From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hyperfine: 1.21.0 -> 2.0.0
Date: Thu, 08 Oct 2026 05:00:03 +0000
Message-ID: <571609.patch.d0200c5312ef@nixpkgs.nixlore.dev>
In-Reply-To: <571609@nixpkgs.nixlore.dev>
References: <571609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571609/commits/d0200c5312ef0449886214eb378bd501c4333f59
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sharkdp/hyperfine/compare/v1.21.0...v2.0.0
Changelog: https://github.com/sharkdp/hyperfine/blob/v2.0.0/CHANGELOG.md

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/hy/hyperfine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hy/hyperfine/package.nix b/pkgs/by-name/hy/hyperfine/package.nix
index 5429f655f1cc..b128cc74feb4 100644
--- a/pkgs/by-name/hy/hyperfine/package.nix
+++ b/pkgs/by-name/hy/hyperfine/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hyperfine";
-  version = "1.21.0";
+  version = "2.0.0";
 
   src = fetchFromGitHub {
     owner = "sharkdp";
     repo = "hyperfine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-END6Zn5v/mfww/hg+VW76YCzQn/NJA3wJIFNMs8Mq1E=";
+    hash = "sha256-VCan4dLZAG3bOPlZfh2ydmrQHR9K/74zbOyOXRZGMUA=";
   };
 
-  cargoHash = "sha256-cEEuQKYPJRm/QGv028jYKB6T1D1ETxFvOcOkmZaiLIY=";
+  cargoHash = "sha256-gKoD573Lz9FChPoNeC9R3xn228aMrz+BA9sXZXuKF2k=";
 
   nativeBuildInputs = [ installShellFiles ];
 
