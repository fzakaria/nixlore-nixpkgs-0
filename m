From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] yams: remove `doCheck = false`
Date: Sun, 12 Jul 2026 05:55:34 +0000
Message-ID: <540960.patch.77056ce88a7d@nixpkgs.nixlore.dev>
In-Reply-To: <540960@nixpkgs.nixlore.dev>
References: <540960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540960/commits/77056ce88a7dea06f75f62b6f46e9f5baa2176e7
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python builder doesn't error when there's no checks
---
 pkgs/by-name/ya/yams/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ya/yams/package.nix b/pkgs/by-name/ya/yams/package.nix
index 07a8b691d090..f4bc337dbb2e 100644
--- a/pkgs/by-name/ya/yams/package.nix
+++ b/pkgs/by-name/ya/yams/package.nix
@@ -26,8 +26,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     requests
   ];
 
-  doCheck = false;
-
   pythonImportsCheck = [ "yams.scrobble" ];
 
   meta = {
