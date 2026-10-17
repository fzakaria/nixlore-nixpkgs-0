From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gdown: 6.4.1 -> 6.5.2
Date: Sat, 17 Oct 2026 08:31:52 +0000
Message-ID: <575181.patch.69034793983f@nixpkgs.nixlore.dev>
In-Reply-To: <575181@nixpkgs.nixlore.dev>
References: <575181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575181/commits/69034793983f7f80c3cdd71a37a0813b2b6efe5c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gdown/default.nix b/pkgs/development/python-modules/gdown/default.nix
index d91f4d70756a..55cfc8749159 100644
--- a/pkgs/development/python-modules/gdown/default.nix
+++ b/pkgs/development/python-modules/gdown/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gdown";
-  version = "6.4.1";
+  version = "6.5.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-dGTS/bMbrpfK7ID+K1vI6IQA2Ip1n8Vqw3IbytLlKb4=";
+    hash = "sha256-03Lufhn7Uh7M3D+px3s4zgWR2GuD7bexUYNUF6/rFi8=";
   };
 
   build-system = [
