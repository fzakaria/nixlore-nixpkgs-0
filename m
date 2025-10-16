From: "DeimElias" <100871962+DeimElias@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] cups-zj-58: update version name and fix typo
Date: Thu, 16 Oct 2025 21:13:35 +0000
Message-ID: <452734.patch.78ec61a22db1@nixpkgs.nixlore.dev>
In-Reply-To: <452734@nixpkgs.nixlore.dev>
References: <452734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452734/commits/78ec61a22db1518ac46486efea84c76bb4238d59
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/by-name/cu/cups-zj-58/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cu/cups-zj-58/package.nix b/pkgs/by-name/cu/cups-zj-58/package.nix
index c2b92a7f6fc0..488a8faab6fe 100644
--- a/pkgs/by-name/cu/cups-zj-58/package.nix
+++ b/pkgs/by-name/cu/cups-zj-58/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation {
   pname = "cups-zj-58";
-  version = "2019-04-28";
+  version = "0-unstable-2019-04-28";
 
   src = fetchFromGitHub {
     owner = "klirichek";
     repo = "zj-58";
     rev = "64743565df4379098b68a197d074c86617a8fc0a";
-    sha256 = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";
+    hash = "sha256-4l9NRfp0hiPDC6dtFsq7jLf0Gn9tktGy6oZ4GHxSfbw=";
   };
 
   nativeBuildInputs = [
