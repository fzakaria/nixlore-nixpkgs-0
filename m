From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/43] peacock: 8.10.1 -> 8.10.2
Date: Thu, 26 Nov 2026 08:14:53 +0000
Message-ID: <593487.patch.e10356e16936@nixpkgs.nixlore.dev>
In-Reply-To: <593487@nixpkgs.nixlore.dev>
References: <593487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593487/commits/e10356e169362a535f8e51da7f5b0356d3d5f0e4
X-GitHub-Login: MashyBasker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/thepeacockproject/Peacock/compare/v8.10.1...v8.10.2

Changelog: https://github.com/thepeacockproject/Peacock/releases/tag/v8.10.2
---
 pkgs/by-name/pe/peacock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/peacock/package.nix b/pkgs/by-name/pe/peacock/package.nix
index c089313cd3c7..4a06a6e312a6 100644
--- a/pkgs/by-name/pe/peacock/package.nix
+++ b/pkgs/by-name/pe/peacock/package.nix
@@ -14,13 +14,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "peacock";
-  version = "8.10.1";
+  version = "8.10.2";
 
   src = fetchFromGitHub {
     owner = "thepeacockproject";
     repo = "Peacock";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FKYZHyIU1M6P4oktO7U59JSJHkf/Hzs8PttmfdWE/UU=";
+    hash = "sha256-yEJLVAUeSRUwPjg6gMz/EHZmR2uNvsG7TnKE+3YTVSI=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/thepeacockproject/Peacock/blob/master/package.json#L107
