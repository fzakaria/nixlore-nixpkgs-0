From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.authres: add changelog
Date: Wed, 03 Jun 2026 15:00:20 +0000
Message-ID: <527608.patch.d61d8210a99b@nixpkgs.nixlore.dev>
In-Reply-To: <527608@nixpkgs.nixlore.dev>
References: <527608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527608/commits/d61d8210a99b736c318481300bac609959429eff
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/authres/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
index 31940a3d071a..4607867451da 100644
--- a/pkgs/development/python-modules/authres/default.nix
+++ b/pkgs/development/python-modules/authres/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage (finalAttrs: {
       Python/Python3.
     '';
     homepage = "https://launchpad.net/authentication-results-python";
+    changelog = "https://git.launchpad.net/authentication-results-python/tree/CHANGES";
     license = lib.licenses.bsd3;
   };
 })
