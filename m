From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] czkawka: remove redundant strictDeps
Date: Thu, 08 Oct 2026 13:37:15 +0000
Message-ID: <571730.patch.e5e444dd995e@nixpkgs.nixlore.dev>
In-Reply-To: <571730@nixpkgs.nixlore.dev>
References: <571730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571730/commits/e5e444dd995e18a3fc52f5eb3a2d70627e39c216
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/cz/czkawka/package.nix b/pkgs/by-name/cz/czkawka/package.nix
index 5f184d7be4d8..c3eb1b1fda1a 100644
--- a/pkgs/by-name/cz/czkawka/package.nix
+++ b/pkgs/by-name/cz/czkawka/package.nix
@@ -67,8 +67,6 @@ let
 
     nativeCheckInputs = [ xvfb-run ];
 
-    strictDeps = true;
-
     doCheck = stdenv.hostPlatform.isLinux && (stdenv.hostPlatform == stdenv.buildPlatform);
 
     checkPhase = ''
