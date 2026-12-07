From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jpegoptim: 1.5.6 -> 1.5.7
Date: Mon, 07 Dec 2026 03:53:15 +0000
Message-ID: <598588.patch.ee3572974828@nixpkgs.nixlore.dev>
In-Reply-To: <598588@nixpkgs.nixlore.dev>
References: <598588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598588/commits/ee35729748284440d34c883d7aca30ce42d12967
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jp/jpegoptim/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jp/jpegoptim/package.nix b/pkgs/by-name/jp/jpegoptim/package.nix
index 4d457153574d..e4aeeb800b62 100644
--- a/pkgs/by-name/jp/jpegoptim/package.nix
+++ b/pkgs/by-name/jp/jpegoptim/package.nix
@@ -6,14 +6,14 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.5.6";
+  version = "1.5.7";
   pname = "jpegoptim";
 
   src = fetchFromGitHub {
     owner = "tjko";
     repo = "jpegoptim";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-Nw9mz5zefkRwqkTIyBQyDlANHEx4dztiIiTuXUnuCKM=";
+    sha256 = "sha256-ahu2zuLkzhDZn4H9u6ySIfK09DrvQxUY0nFtoZjlcrc=";
   };
 
   # There are no checks, it seems.
