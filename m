From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] weblate: relax hiredis dependency
Date: Sun, 07 Jun 2026 14:56:52 +0000
Message-ID: <529164.patch.e630647319b8@nixpkgs.nixlore.dev>
In-Reply-To: <529164@nixpkgs.nixlore.dev>
References: <529164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529164/commits/e630647319b86cafb364388e970badd7f6f1f00d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9eea4b07a036acd90b9a98bab244703a80fbe591)
---
 pkgs/by-name/we/weblate/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index eeeaf2c02ea2..00ab7b20626d 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -97,6 +97,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "requests"
     "pygobject"
     "certifi"
+    "hiredis"
   ];
 
   dependencies =
