From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: chore: remove unnecessary set update
Date: Wed, 17 Dec 2025 22:08:24 +0000
Message-ID: <471822.patch.b19c570201c3@nixpkgs.nixlore.dev>
In-Reply-To: <471822@nixpkgs.nixlore.dev>
References: <471822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471822/commits/b19c570201c34f38795a99546d38b32eef6a2d1f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 353eec600b300fa8e6b67bf8ff14d7f38ab1cdf5)
---
 pkgs/development/interpreters/python/mk-python-derivation.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 04deb32b6a3a..4092c64ba713 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -417,8 +417,6 @@ let
           dependencies
           optional-dependencies
           ;
-      }
-      // {
         updateScript = nix-update-script { };
       }
       // attrs.passthru or { };
