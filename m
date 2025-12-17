From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildPythonPackage: chore: remove unnecessary set update
Date: Wed, 17 Dec 2025 14:25:13 +0000
Message-ID: <471681.patch.353eec600b30@nixpkgs.nixlore.dev>
In-Reply-To: <471681@nixpkgs.nixlore.dev>
References: <471681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471681/commits/353eec600b300fa8e6b67bf8ff14d7f38ab1cdf5
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
