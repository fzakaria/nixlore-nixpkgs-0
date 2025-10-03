From: "Dinesh Methre" <methre.d1n35h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] magic-vlsi: 8.3.552 -> 8.3.555
Date: Fri, 03 Oct 2025 23:33:26 +0000
Message-ID: <448377.patch.ac01563171a8@nixpkgs.nixlore.dev>
In-Reply-To: <448377@nixpkgs.nixlore.dev>
References: <448377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448377/commits/ac01563171a8136446cb96e534e8868eec67aae9
X-GitHub-Login: segf4u1t-139
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/magic-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/magic-vlsi/package.nix b/pkgs/by-name/ma/magic-vlsi/package.nix
index a10cc0a7c9f0..ab6c05ec0095 100644
--- a/pkgs/by-name/ma/magic-vlsi/package.nix
+++ b/pkgs/by-name/ma/magic-vlsi/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "magic-vlsi";
-  version = "8.3.552";
+  version = "8.3.555";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "magic";
     tag = "${version}";
-    sha256 = "sha256-a3sSAvLarn33WqMovZu0rzvRqN4DfT+LZgUr3O5zdc8=";
+    sha256 = "sha256-O/W2gWdL4z7JSAv+ZvTkQ6ApKLhrg4UwGde68qSwq3c=";
     leaveDotGit = true;
   };
 
