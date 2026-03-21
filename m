From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.importmagic: add `meta.changelog`
Date: Sat, 21 Mar 2026 18:16:19 +0000
Message-ID: <502009.patch.ba9353807934@nixpkgs.nixlore.dev>
In-Reply-To: <502009@nixpkgs.nixlore.dev>
References: <502009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502009/commits/ba9353807934e11e41bfc441485f8ba3ff6a4689
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/importmagic/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/importmagic/default.nix b/pkgs/development/python-modules/importmagic/default.nix
index 3d1e2f71c0b4..609e65a985a8 100644
--- a/pkgs/development/python-modules/importmagic/default.nix
+++ b/pkgs/development/python-modules/importmagic/default.nix
@@ -27,6 +27,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python Import Magic - automagically add, remove and manage imports";
     homepage = "https://github.com/alecthomas/importmagic";
+    changelog = "https://github.com/alecthomas/importmagic/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd0;
     maintainers = with lib.maintainers; [ onny ];
   };
