From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/32] python3Packages.alibabacloud-tea-util: add structuredAttrs
Date: Thu, 25 Jun 2026 23:27:50 +0000
Message-ID: <535426.patch.13efe068ab74@nixpkgs.nixlore.dev>
In-Reply-To: <535426@nixpkgs.nixlore.dev>
References: <535426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535426/commits/13efe068ab74ddac97c5e320f82f8fc0a042d995
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-util/default.nix            | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
index 60f619147053..9cc91a7c0d81 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-util/default.nix
@@ -11,6 +11,8 @@ buildPythonPackage (finalAttrs: {
   version = "0.3.14";
   pyproject = true;
 
+  __structuredAttrs = true;
+
   src = fetchPypi {
     pname = "alibabacloud_tea_util";
     inherit (finalAttrs) version;
