From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] math-preview: 5.1.2-unstable-2024-08-01 -> 5.1.1
Date: Sun, 25 Jan 2026 01:49:39 +0000
Message-ID: <483530.patch.6ed3a3a7b94b@nixpkgs.nixlore.dev>
In-Reply-To: <483530@nixpkgs.nixlore.dev>
References: <483530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483530/commits/6ed3a3a7b94beffae96f8814bd2cc80ed02b2722
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/math-preview/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/math-preview/package.nix b/pkgs/by-name/ma/math-preview/package.nix
index f7e0ee4af92d..e8bad1caa1d2 100644
--- a/pkgs/by-name/ma/math-preview/package.nix
+++ b/pkgs/by-name/ma/math-preview/package.nix
@@ -8,7 +8,7 @@
 
 buildNpmPackage {
   pname = "math-preview";
-  version = "5.1.2-unstable-2024-08-01";
+  version = "5.1.1";
   inherit nodejs;
 
   src = fetchFromGitLab {
