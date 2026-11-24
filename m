From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libetpan: 1.10.1 -> 2.0.1
Date: Tue, 24 Nov 2026 03:50:54 +0000
Message-ID: <592414.patch.e5ffa831ad9e@nixpkgs.nixlore.dev>
In-Reply-To: <592414@nixpkgs.nixlore.dev>
References: <592414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592414/commits/e5ffa831ad9e8f2ebdbf95e62388b829eaf3a433
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libetpan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libetpan/package.nix b/pkgs/by-name/li/libetpan/package.nix
index 79191951d5ff..765a9a8baae1 100644
--- a/pkgs/by-name/li/libetpan/package.nix
+++ b/pkgs/by-name/li/libetpan/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libetpan";
-  version = "1.10.1";
+  version = "2.0.1";
 
   src = fetchFromGitHub {
     owner = "dinhvh";
     repo = "libetpan";
     tag = finalAttrs.version;
-    hash = "sha256-OBLGek7WYjiAiMMhycbx4eUy8d4XLF/B9p7GGO6LFHA=";
+    hash = "sha256-4dxL5TrKRhaafwuPvjb7YZ28unO87Es2QlDlJIuTKx0=";
   };
 
   outputs = [
