From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/20] python3Packages.alibabacloud-gateway-pop: remove redundant __structuredAttrs
Date: Fri, 18 Sep 2026 16:52:58 +0000
Message-ID: <564651.patch.7088103971c0@nixpkgs.nixlore.dev>
In-Reply-To: <564651@nixpkgs.nixlore.dev>
References: <564651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564651/commits/7088103971c097cd02fd669678301f724eb75189
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-gateway-pop/default.nix         | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
index 72bac3a485c9..42870a34514b 100644
--- a/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-gateway-pop/default.nix
@@ -12,8 +12,6 @@ buildPythonPackage (finalAttrs: {
   version = "0.1.6";
   pyproject = true;
 
-  __structuredAttrs = true;
-
   src = fetchPypi {
     pname = "alibabacloud_gateway_pop";
     inherit (finalAttrs) version;
