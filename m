From: =?utf-8?q?Johannes_M=C3=BCller?= <straightshoota@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] Crystal 1.18.2
Date: Sat, 18 Oct 2025 12:23:57 +0000
Message-ID: <453209.patch.436f35019305@nixpkgs.nixlore.dev>
In-Reply-To: <453209@nixpkgs.nixlore.dev>
References: <453209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453209/commits/436f35019305d061112137b53d2f6f6662f15f21
X-GitHub-Login: straight-shoota
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/crystal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index 53d51fb3e810..30c53688cbeb 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -326,8 +326,8 @@ rec {
   };
 
   crystal_1_18 = generic {
-    version = "1.18.1";
-    sha256 = "sha256-6bJnonQyPtWIl1ex1tw3QercDl4ZQcvuVNYiWzMpGZ0=";
+    version = "1.18.2";
+    sha256 = "sha256-bwKs9bwD1WfS95DSxVY5AjT5Q61jOsfAH897tmiurng=";
     binary = binaryCrystal_1_10;
     llvmPackages = llvmPackages_21;
     doCheck = false;
