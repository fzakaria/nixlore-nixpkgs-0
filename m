From: "Aleksi Hannula" <ahannula4+nixgit@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] minimal-bootstrap.gcc-glibc: fix build on aarch64-linux
Date: Thu, 05 Feb 2026 19:40:03 +0000
Message-ID: <487398.patch.e8e7a3a32401@nixpkgs.nixlore.dev>
In-Reply-To: <487398@nixpkgs.nixlore.dev>
References: <487398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487398/commits/e8e7a3a324010d0dce4b9c22e4b71c94895ab254
X-GitHub-Login: Gskartwii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
index b91f1af133d5..66813ae06de9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gcc/glibc.nix
@@ -25,6 +25,7 @@ let
   version = "15.2.0";
   linkerName =
     {
+      aarch64-linux = "ld-linux-aarch64.so.1";
       i686-linux = "ld-linux.so.2";
       x86_64-linux = "ld-linux-x86-64.so.2";
     }
