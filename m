From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tcia-utils: 3.2.1 -> 3.3.4
Date: Tue, 28 Apr 2026 10:34:44 +0000
Message-ID: <514381.patch.9e1c3747b596@nixpkgs.nixlore.dev>
In-Reply-To: <514381@nixpkgs.nixlore.dev>
References: <514381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514381/commits/9e1c3747b596c96fe1052f844cc51eb04712df86
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tcia-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tcia-utils/default.nix b/pkgs/development/python-modules/tcia-utils/default.nix
index 71ee5c7821de..4bb74fad1e97 100644
--- a/pkgs/development/python-modules/tcia-utils/default.nix
+++ b/pkgs/development/python-modules/tcia-utils/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tcia-utils";
-  version = "3.2.1";
+  version = "3.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
