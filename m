From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] minimal-bootstrap.gcc-latest: 15.3.0 -> 16.2.0
Date: Thu, 02 Jul 2026 12:20:17 +0000
Message-ID: <537781.patch.188f6b434adf@nixpkgs.nixlore.dev>
In-Reply-To: <537781@nixpkgs.nixlore.dev>
References: <537781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537781/commits/188f6b434adf468f419c598c6ab3a99300c00e0f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gcc.gnu.org/gcc-16/changes.html
---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
index 0489f9ceb125..568ca57936bd 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/latest.nix
@@ -21,11 +21,11 @@
 }:
 let
   pname = "gcc";
-  version = "15.3.0";
+  version = "16.2.0";
 
   src = fetchurl {
     url = "mirror://gnu/gcc/gcc-${version}/gcc-${version}.tar.xz";
-    hash = "sha256-+lnBvu+JlfJ8TXHB3yJ1hxiTFdPm+v8btDBuYbDFMOs=";
+    hash = "sha256-5nOOKVl/czJwcxqpBgDzf/3ARQed/CfsfoGSzIEIXD4=";
   };
 
   gmpVersion = "6.3.0";
