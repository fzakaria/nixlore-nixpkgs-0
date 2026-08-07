From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pyjks: add meta.changelog
Date: Fri, 07 Aug 2026 22:00:01 +0000
Message-ID: <550321.patch.3a4391ce8304@nixpkgs.nixlore.dev>
In-Reply-To: <550321@nixpkgs.nixlore.dev>
References: <550321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550321/commits/3a4391ce8304320cbba953d1d8f01301627e12b8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyjks/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pyjks/default.nix b/pkgs/development/python-modules/pyjks/default.nix
index d8ff7699cb26..46aeb527cf2a 100644
--- a/pkgs/development/python-modules/pyjks/default.nix
+++ b/pkgs/development/python-modules/pyjks/default.nix
@@ -35,6 +35,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Pure-Python Java Keystore (JKS) library";
+    changelog = "https://github.com/kurtbrose/pyjks/blob/v${finalAttrs.version}/CHANGELOG.md";
     homepage = "https://github.com/kurtbrose/pyjks";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ kamadorueda ];
