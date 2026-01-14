From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] minimal-bootstrap.gnugrep-static: 3.11 -> 3.12
Date: Wed, 14 Jan 2026 17:12:53 +0000
Message-ID: <480093.patch.69f972fece0e@nixpkgs.nixlore.dev>
In-Reply-To: <480093@nixpkgs.nixlore.dev>
References: <480093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480093/commits/69f972fece0e77bc5c89ddb6c2b52065972dc244
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
index 696a70a3faff..cf6b9d9e246e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnugrep/static.nix
@@ -18,11 +18,11 @@
 }:
 let
   pname = "gnugrep-static";
-  version = "3.11";
+  version = "3.12";
 
   src = fetchurl {
     url = "mirror://gnu/grep/grep-${version}.tar.xz";
-    hash = "sha256-HbKu3eidDepCsW2VKPiUyNFdrk4ZC1muzHj1qVEnbqs=";
+    hash = "sha256-JkmyfA6Q5jLq3NdXvgbG6aT0jZQd5R58D4P/dkCKB7k=";
   };
 in
 bash.runCommand "${pname}-${version}"
