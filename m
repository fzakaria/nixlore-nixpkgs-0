From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vllm: 0.10.1.1 -> 0.10.2
Date: Sun, 14 Sep 2025 03:32:48 +0000
Message-ID: <442802.patch.0e00238907f1@nixpkgs.nixlore.dev>
In-Reply-To: <442802@nixpkgs.nixlore.dev>
References: <442802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442802/commits/0e00238907f1ded0e43b682ee68d1184f707a3f9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/vllm/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vllm/default.nix b/pkgs/development/python-modules/vllm/default.nix
index e2c537d977e4..65b8413e9138 100644
--- a/pkgs/development/python-modules/vllm/default.nix
+++ b/pkgs/development/python-modules/vllm/default.nix
@@ -266,7 +266,7 @@ in
 
 buildPythonPackage rec {
   pname = "vllm";
-  version = "0.10.1.1";
+  version = "0.10.2";
   pyproject = true;
 
   # https://github.com/vllm-project/vllm/issues/12083
@@ -278,7 +278,7 @@ buildPythonPackage rec {
     owner = "vllm-project";
     repo = "vllm";
     tag = "v${version}";
-    hash = "sha256-lLNjBv5baER0AArX3IV4HWjDZ2jTGXyGIvnHupR8MGM=";
+    hash = "sha256-GA7vnaVTuRH0n4Jll/mkv7gqu5vpvJSgEmrLAXRTcH0=";
   };
 
   patches = [
