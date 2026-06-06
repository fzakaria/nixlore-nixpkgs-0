From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.bech32: fix meta.homepage URL
Date: Sat, 06 Jun 2026 08:45:46 +0000
Message-ID: <528720.patch.5c812b4e7078@nixpkgs.nixlore.dev>
In-Reply-To: <528720@nixpkgs.nixlore.dev>
References: <528720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528720/commits/5c812b4e7078300f05b5d6a236f32e4bbc859f9f
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bech32/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bech32/default.nix b/pkgs/development/python-modules/bech32/default.nix
index dbe73744fc39..4754471728ab 100644
--- a/pkgs/development/python-modules/bech32/default.nix
+++ b/pkgs/development/python-modules/bech32/default.nix
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "bech32" ];
 
   meta = {
-    homepage = "https://pypi.org/project/bech32/";
+    homepage = "https://github.com/fiatjaf/bech32";
     license = with lib.licenses; [ mit ];
   };
 })
