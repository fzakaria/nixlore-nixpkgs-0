From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.streamlabswater: unbreak meta.homepage
Date: Sun, 30 Aug 2026 11:46:34 +0000
Message-ID: <557986.patch.696a33ad38a4@nixpkgs.nixlore.dev>
In-Reply-To: <557986@nixpkgs.nixlore.dev>
References: <557986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557986/commits/696a33ad38a4955b97ca591d058e9d6a01d4e515
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlabswater/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/streamlabswater/default.nix b/pkgs/development/python-modules/streamlabswater/default.nix
index c5ceed6afce7..95c9099094cc 100644
--- a/pkgs/development/python-modules/streamlabswater/default.nix
+++ b/pkgs/development/python-modules/streamlabswater/default.nix
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Python library for the StreamLabs API";
-    homepage = "https://github.com/streamlabswater/stream-python";
+    homepage = "https://github.com/cpopp/streamlabswater-python";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
