From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.sam2: update meta.homepage
Date: Tue, 09 Dec 2025 03:41:20 +0000
Message-ID: <469168.patch.d713406eb7de@nixpkgs.nixlore.dev>
In-Reply-To: <469168@nixpkgs.nixlore.dev>
References: <469168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469168/commits/d713406eb7deb4eed46d28635e479b30dbbf833a
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sam2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sam2/default.nix b/pkgs/development/python-modules/sam2/default.nix
index a59d1aa189ec..0a2e15055ddb 100644
--- a/pkgs/development/python-modules/sam2/default.nix
+++ b/pkgs/development/python-modules/sam2/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "SAM 2: Segment Anything in Images and Videos";
-    homepage = "http://pypi.org/project/sam2";
+    homepage = "https://github.com/facebookresearch/sam2";
     license = with lib.licenses; [
       bsd3
       asl20
