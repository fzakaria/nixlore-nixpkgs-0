From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picat: add riscv64-linux support
Date: Mon, 12 Oct 2026 12:19:27 +0000
Message-ID: <573173.patch.b8b986d476b3@nixpkgs.nixlore.dev>
In-Reply-To: <573173@nixpkgs.nixlore.dev>
References: <573173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573173/commits/b8b986d476b37586cbb43f165e2868118a691886
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picat/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/picat/package.nix b/pkgs/by-name/pi/picat/package.nix
index 511899f77f0d..b6dd12790d6e 100644
--- a/pkgs/by-name/pi/picat/package.nix
+++ b/pkgs/by-name/pi/picat/package.nix
@@ -30,6 +30,7 @@ stdenv.mkDerivation {
     {
       x86_64-linux = "linux64";
       aarch64-linux = "linux64";
+      riscv64-linux = "linux64";
       x86_64-cygwin = "cygwin64";
       aarch64-darwin = "mac64";
     }
@@ -67,6 +68,7 @@ stdenv.mkDerivation {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-cygwin"
       "aarch64-darwin"
     ];
