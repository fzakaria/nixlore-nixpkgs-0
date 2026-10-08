From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] ghdump: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:25 +0000
Message-ID: <571730.patch.91bc61cc08a5@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/91bc61cc08a575e38102528df57d64750f432e05
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghdump/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghdump/package.nix b/pkgs/by-name/gh/ghdump/package.nix
index 294f8f49f773..3506d17d3c85 100644
--- a/pkgs/by-name/gh/ghdump/package.nix
+++ b/pkgs/by-name/gh/ghdump/package.nix
@@ -11,7 +11,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
   version = "0.2.2";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "drupol";
