From: "drafolin" <derg@drafolin.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.tidalapi: add drafolin as maintainer
Date: Fri, 17 Oct 2025 10:03:37 +0000
Message-ID: <452881.patch.3bac721aaf0b@nixpkgs.nixlore.dev>
In-Reply-To: <452881@nixpkgs.nixlore.dev>
References: <452881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452881/commits/3bac721aaf0b6b20f5864c836814e3f2fc2c5bb0
X-GitHub-Login: drafolin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tidalapi/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 3cdf09db9632..f46ecc016488 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -49,6 +49,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/tamland/python-tidal";
     license = lib.licenses.gpl3;
     maintainers = with lib.maintainers; [
+      drafolin
       drawbu
       ryand56
     ];
