From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.rns: use `reticulum` license
Date: Thu, 25 Jun 2026 10:01:22 +0000
Message-ID: <535222.patch.8e99b441b3ea@nixpkgs.nixlore.dev>
In-Reply-To: <535222@nixpkgs.nixlore.dev>
References: <535222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535222/commits/8e99b441b3ea8c181479461a1182df5ed698c0b8
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rns/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index d2254cd71709..49174a8f8eab 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -49,9 +49,7 @@ buildPythonPackage (finalAttrs: {
     description = "Cryptography-based networking stack for wide-area networks";
     homepage = "https://reticulum.network";
     changelog = "https://github.com/markqvist/Reticulum/blob/${finalAttrs.version}/Changelog.md";
-    # Reticulum License
-    # https://github.com/markqvist/Reticulum/blob/master/LICENSE
-    license = lib.licenses.unfree;
+    license = lib.licenses.reticulum;
     maintainers = with lib.maintainers; [
       drupol
       fab
