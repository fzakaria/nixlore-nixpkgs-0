From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdb-dashboard: set pname instead of name
Date: Fri, 23 Jan 2026 10:22:36 +0000
Message-ID: <483017.patch.07c26f498dde@nixpkgs.nixlore.dev>
In-Reply-To: <483017@nixpkgs.nixlore.dev>
References: <483017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483017/commits/07c26f498ddef88318111f53dc47ab74bbb69e76
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gd/gdb-dashboard/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gd/gdb-dashboard/package.nix b/pkgs/by-name/gd/gdb-dashboard/package.nix
index 5aaf4218fecc..badac418d66a 100644
--- a/pkgs/by-name/gd/gdb-dashboard/package.nix
+++ b/pkgs/by-name/gd/gdb-dashboard/package.nix
@@ -8,7 +8,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "gdb-dashboard";
+  pname = "gdb-dashboard";
   version = "0.17.4";
 
   src = fetchFromGitHub {
