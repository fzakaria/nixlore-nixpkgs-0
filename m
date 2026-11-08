From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/59] python3Packages.protobuf-py-pure: remove redundant __structuredAttrs
Date: Sun, 08 Nov 2026 00:22:52 +0000
Message-ID: <584769.patch.5e3a296e94a9@nixpkgs.nixlore.dev>
In-Reply-To: <584769@nixpkgs.nixlore.dev>
References: <584769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584769/commits/5e3a296e94a9fb46d6c8d2b098dd7ce73c7b3f3b
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/protobuf-py-pure/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/protobuf-py-pure/default.nix b/pkgs/development/python-modules/protobuf-py-pure/default.nix
index a1272d52f58c..396c071daa47 100644
--- a/pkgs/development/python-modules/protobuf-py-pure/default.nix
+++ b/pkgs/development/python-modules/protobuf-py-pure/default.nix
@@ -11,7 +11,6 @@ buildPythonPackage (finalAttrs: {
   pname = "protobuf-py-pure";
   version = "0.7.0";
   pyproject = true;
-  __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "protobuf_py_pure";
