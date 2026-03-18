From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trino-python-client: add orjson
Date: Wed, 18 Mar 2026 09:51:34 +0000
Message-ID: <500979.patch.eeb5ac61f538@nixpkgs.nixlore.dev>
In-Reply-To: <500979@nixpkgs.nixlore.dev>
References: <500979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500979/commits/eeb5ac61f538b0ef20164de786bd37e070174871
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/trino-python-client/default.nix            | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/trino-python-client/default.nix b/pkgs/development/python-modules/trino-python-client/default.nix
index 61899625be11..dcac97f86a56 100644
--- a/pkgs/development/python-modules/trino-python-client/default.nix
+++ b/pkgs/development/python-modules/trino-python-client/default.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  buildPythonPackage,
   boto3,
+  buildPythonPackage,
   fetchFromGitHub,
   httpretty,
   keyring,
   lz4,
+  orjson,
   pytestCheckHook,
   python-dateutil,
   pytz,
@@ -35,6 +36,7 @@ buildPythonPackage rec {
 
   dependencies = [
     lz4
+    orjson
     python-dateutil
     pytz
     requests
