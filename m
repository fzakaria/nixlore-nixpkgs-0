From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.aprslib: fix misleading comment
Date: Fri, 05 Jun 2026 02:47:40 +0000
Message-ID: <528194.patch.a7f9dea77225@nixpkgs.nixlore.dev>
In-Reply-To: <528194@nixpkgs.nixlore.dev>
References: <528194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528194/commits/a7f9dea772254ef9dd45873aa9f89ff22778f727
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/aprslib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aprslib/default.nix b/pkgs/development/python-modules/aprslib/default.nix
index a9805f2c8ae0..1296477e045e 100644
--- a/pkgs/development/python-modules/aprslib/default.nix
+++ b/pkgs/development/python-modules/aprslib/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ setuptools ];
 
-  doCheck = false; # mox3 is disabled on python311
+  doCheck = false; # mox3 is not packaged
 
   nativeCheckInputs = [ pytestCheckHook ];
 
