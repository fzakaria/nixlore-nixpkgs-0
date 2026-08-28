From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/82] minimal-bootstrap.glibc-headers: 2.42 -> 2.44
Date: Fri, 28 Aug 2026 17:10:44 +0000
Message-ID: <557451.patch.9149e326c565@nixpkgs.nixlore.dev>
In-Reply-To: <557451@nixpkgs.nixlore.dev>
References: <557451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557451/commits/9149e326c565f95aa2cc0ddc027064ae11dd9830
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/glibc/headers.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/glibc/headers.nix b/pkgs/os-specific/linux/minimal-bootstrap/glibc/headers.nix
index 2a4676231f2f..b636629bff8d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/glibc/headers.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/glibc/headers.nix
@@ -21,11 +21,11 @@
 }:
 let
   pname = "glibc-headers";
-  version = "2.42";
+  version = "2.44";
 
   src = fetchurl {
     url = "mirror://gnu/libc/glibc-${version}.tar.xz";
-    hash = "sha256-0XdeMuRijmTvkw9DW2e7Y691may2viszW58Z8WUJ8X8=";
+    hash = "sha256-N/YA8r7zxegwAUcFlWiyouQKetbMxlzpQlVtSUKcxmc=";
   };
 in
 bash.runCommand "${pname}-${version}"
