From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.bce-python-sdk: update meta.homepage
Date: Tue, 28 Oct 2025 00:05:50 +0000
Message-ID: <456329.patch.05f443368ffe@nixpkgs.nixlore.dev>
In-Reply-To: <456329@nixpkgs.nixlore.dev>
References: <456329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456329/commits/05f443368ffe4a300523c692954f17668cf6874c
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bce-python-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bce-python-sdk/default.nix b/pkgs/development/python-modules/bce-python-sdk/default.nix
index cc2a0c2c15e5..f98f4c5cb2d8 100644
--- a/pkgs/development/python-modules/bce-python-sdk/default.nix
+++ b/pkgs/development/python-modules/bce-python-sdk/default.nix
@@ -37,7 +37,7 @@ buildPythonPackage {
 
   meta = {
     description = "Baidu Cloud Engine SDK for python";
-    homepage = "https://pypi.org/project/bce-python-sdk";
+    homepage = "https://github.com/baidubce/bce-sdk-python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ kyehn ];
   };
