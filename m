From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.configclass: add meta.changelog
Date: Wed, 09 Sep 2026 11:45:11 +0000
Message-ID: <561580.patch.ead9e32f6112@nixpkgs.nixlore.dev>
In-Reply-To: <561580@nixpkgs.nixlore.dev>
References: <561580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561580/commits/ead9e32f611268e4d4eef4970429f88090f53d5c
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/configclass/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/configclass/default.nix b/pkgs/development/python-modules/configclass/default.nix
index 123af828beed..874bda10e19e 100644
--- a/pkgs/development/python-modules/configclass/default.nix
+++ b/pkgs/development/python-modules/configclass/default.nix
@@ -30,6 +30,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python to class to hold configuration values";
     homepage = "https://github.com/schettino72/configclass/";
+    changelog = "https://github.com/schettino72/configclass/blob/${finalAttrs.version}/CHANGES";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ onny ];
   };
