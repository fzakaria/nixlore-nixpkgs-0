From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.digi-xbee: add meta.changelog
Date: Sun, 09 Aug 2026 03:18:35 +0000
Message-ID: <550681.patch.bd8ac62097dc@nixpkgs.nixlore.dev>
In-Reply-To: <550681@nixpkgs.nixlore.dev>
References: <550681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550681/commits/bd8ac62097dc5dcebf3b96460c2f7c0151aba8ca
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/digi-xbee/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/digi-xbee/default.nix b/pkgs/development/python-modules/digi-xbee/default.nix
index aedf61abaeb8..35e6bcc381de 100644
--- a/pkgs/development/python-modules/digi-xbee/default.nix
+++ b/pkgs/development/python-modules/digi-xbee/default.nix
@@ -50,6 +50,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library to interact with Digi International's XBee radio frequency modules";
+    changelog = "https://github.com/digidotcom/xbee-python/blob/${finalAttrs.version}/CHANGELOG.rst";
     homepage = "https://github.com/digidotcom/xbee-python";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ jefflabonte ];
