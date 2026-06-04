From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.anyconfig: add meta.changelog
Date: Thu, 04 Jun 2026 12:30:55 +0000
Message-ID: <527955.patch.c63deb6daef7@nixpkgs.nixlore.dev>
In-Reply-To: <527955@nixpkgs.nixlore.dev>
References: <527955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527955/commits/c63deb6daef72c0ffc3dcb9290dbff1899308a0f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anyconfig/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/anyconfig/default.nix b/pkgs/development/python-modules/anyconfig/default.nix
index 6eeb585d14cd..4248477d1d70 100644
--- a/pkgs/development/python-modules/anyconfig/default.nix
+++ b/pkgs/development/python-modules/anyconfig/default.nix
@@ -51,6 +51,7 @@ buildPythonPackage (finalAttrs: {
     description = "Python library provides common APIs to load and dump configuration files in various formats";
     mainProgram = "anyconfig_cli";
     homepage = "https://github.com/ssato/python-anyconfig";
+    changelog = "https://github.com/ssato/python-anyconfig/releases/tag/RELEASE_${finalAttrs.version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ tboerger ];
   };
