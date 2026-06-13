From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.protobuf: enable __structuredAttrs
Date: Sat, 13 Jun 2026 20:28:39 +0000
Message-ID: <531464.patch.1dc665b0af91@nixpkgs.nixlore.dev>
In-Reply-To: <531464@nixpkgs.nixlore.dev>
References: <531464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531464/commits/1dc665b0af91e936f86e659adf87317638974581
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf/7.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/protobuf/7.nix b/pkgs/development/python-modules/protobuf/7.nix
index c0465363a84f..203c3b9c118a 100644
--- a/pkgs/development/python-modules/protobuf/7.nix
+++ b/pkgs/development/python-modules/protobuf/7.nix
@@ -11,6 +11,7 @@ buildPythonPackage (finalAttrs: {
   pname = "protobuf";
   version = "7.35.1";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
