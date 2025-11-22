From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.json-schema-for-humans: remove disabled
Date: Sat, 22 Nov 2025 01:15:48 +0000
Message-ID: <463893.patch.be1ceb478b7a@nixpkgs.nixlore.dev>
In-Reply-To: <463893@nixpkgs.nixlore.dev>
References: <463893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463893/commits/be1ceb478b7a5765cd60a1528596ff3237709975
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/json-schema-for-humans/default.nix          | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/json-schema-for-humans/default.nix b/pkgs/development/python-modules/json-schema-for-humans/default.nix
index c09c50efd520..5a47a4574ec3 100644
--- a/pkgs/development/python-modules/json-schema-for-humans/default.nix
+++ b/pkgs/development/python-modules/json-schema-for-humans/default.nix
@@ -11,7 +11,6 @@
   poetry-core,
   pygments,
   pytestCheckHook,
-  pythonOlder,
   pytz,
   pyyaml,
   requests,
@@ -22,8 +21,6 @@ buildPythonPackage rec {
   version = "1.5.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "coveooss";
     repo = "json-schema-for-humans";
