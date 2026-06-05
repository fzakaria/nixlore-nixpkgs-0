From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.aqipy-atmotech: add meta.changelog
Date: Fri, 05 Jun 2026 02:48:14 +0000
Message-ID: <528195.patch.49bd1bcac308@nixpkgs.nixlore.dev>
In-Reply-To: <528195@nixpkgs.nixlore.dev>
References: <528195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528195/commits/49bd1bcac3089c1a7d1cc646c148882726601881
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aqipy-atmotech/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/aqipy-atmotech/default.nix b/pkgs/development/python-modules/aqipy-atmotech/default.nix
index ec89b139456d..80a007f0146d 100644
--- a/pkgs/development/python-modules/aqipy-atmotech/default.nix
+++ b/pkgs/development/python-modules/aqipy-atmotech/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Library for AQI calculation";
     homepage = "https://github.com/atmotube/aqipy";
+    changelog = "https://github.com/atmotube/aqipy/releases/tag/${finalAttrs.version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ fab ];
   };
