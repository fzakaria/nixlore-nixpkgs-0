From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxp: 1.76.0 -> 1.84.0
Date: Tue, 01 Dec 2026 00:31:27 +0000
Message-ID: <595879.patch.e3fcb14ed40c@nixpkgs.nixlore.dev>
In-Reply-To: <595879@nixpkgs.nixlore.dev>
References: <595879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595879/commits/e3fcb14ed40cba14abccb9be23dde720dfed6428
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tm/tmuxp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tm/tmuxp/package.nix b/pkgs/by-name/tm/tmuxp/package.nix
index 47c3a4fb8261..2c49e997c2db 100644
--- a/pkgs/by-name/tm/tmuxp/package.nix
+++ b/pkgs/by-name/tm/tmuxp/package.nix
@@ -7,12 +7,12 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tmuxp";
-  version = "1.76.0";
+  version = "1.84.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-rtrTKcWTTpOA7s9D5Kk3L0+HyrZAyWlRBeHpHJ2uyW8=";
+    hash = "sha256-6uXrkz4QnYKfnwem66ENujoX5jh9o/5dzjKbWlsCHoM=";
   };
 
   build-system = with python3Packages; [
