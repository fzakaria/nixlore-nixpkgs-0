From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzip: enable strictDeps
Date: Mon, 26 Jan 2026 01:19:20 +0000
Message-ID: <483833.patch.c8f9654e8456@nixpkgs.nixlore.dev>
In-Reply-To: <483833@nixpkgs.nixlore.dev>
References: <483833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483833/commits/c8f9654e845679c12cf399cf0b5a310cf3e7f181
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

package output appears identical before and after this change.
---
 pkgs/by-name/lz/lzip/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lz/lzip/package.nix b/pkgs/by-name/lz/lzip/package.nix
index 1d92e7e6439a..ae19fee5ee8a 100644
--- a/pkgs/by-name/lz/lzip/package.nix
+++ b/pkgs/by-name/lz/lzip/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   doCheck = true;
   enableParallelBuilding = true;
+  strictDeps = true;
 
   meta = {
     homepage = "https://www.nongnu.org/lzip/lzip.html";
