From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] warpgate: cleanup
Date: Fri, 31 Jul 2026 22:18:04 +0000
Message-ID: <547912.patch.ef8569889752@nixpkgs.nixlore.dev>
In-Reply-To: <547912@nixpkgs.nixlore.dev>
References: <547912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547912/commits/ef85698897523d3e30085b8e6f74843bcb924c15
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fea0fb660bf2029c6ca748bfc9ffd3520423ba7d)
---
 pkgs/by-name/wa/warpgate/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wa/warpgate/package.nix b/pkgs/by-name/wa/warpgate/package.nix
index 0dd6e82729d5..e9136ea3cdfc 100644
--- a/pkgs/by-name/wa/warpgate/package.nix
+++ b/pkgs/by-name/wa/warpgate/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   replaceVars,
-  fetchurl,
   fetchFromGitHub,
   rustPlatform,
   buildNpmPackage,
