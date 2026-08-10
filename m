From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.anova-wifi: enable previously failing test
Date: Mon, 10 Aug 2026 15:40:32 +0000
Message-ID: <551180.patch.d3af7c189414@nixpkgs.nixlore.dev>
In-Reply-To: <551180@nixpkgs.nixlore.dev>
References: <551180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551180/commits/d3af7c189414d4d34a06a2d1241827f7c3b8c33b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anova-wifi/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/anova-wifi/default.nix b/pkgs/development/python-modules/anova-wifi/default.nix
index 62f93ab6b429..edc502120ecf 100644
--- a/pkgs/development/python-modules/anova-wifi/default.nix
+++ b/pkgs/development/python-modules/anova-wifi/default.nix
@@ -38,8 +38,6 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Makes network calls
     "test_async_data_1"
-    # async def functions are not natively supported.
-    "test_can_create"
   ];
 
   pythonImportsCheck = [ "anova_wifi" ];
