From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.contexter: add meta.homepage
Date: Sun, 30 Aug 2026 13:21:02 +0000
Message-ID: <558026.patch.0e6d027dee56@nixpkgs.nixlore.dev>
In-Reply-To: <558026@nixpkgs.nixlore.dev>
References: <558026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558026/commits/0e6d027dee563fa82c03982de754a937b730eb89
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/contexter/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/contexter/default.nix b/pkgs/development/python-modules/contexter/default.nix
index 10420d3b4658..26419faf1517 100644
--- a/pkgs/development/python-modules/contexter/default.nix
+++ b/pkgs/development/python-modules/contexter/default.nix
@@ -22,6 +22,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "contexter" ];
 
   meta = {
+    homepage = "https://bitbucket.org/defnull/contexter";
     license = lib.licenses.mit;
   };
 })
