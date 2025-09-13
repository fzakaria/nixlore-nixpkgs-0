From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openssl: fix powerpc-linux build
Date: Sat, 13 Sep 2025 21:58:58 +0000
Message-ID: <442745.patch.556db31dcbf9@nixpkgs.nixlore.dev>
In-Reply-To: <442745@nixpkgs.nixlore.dev>
References: <442745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442745/commits/556db31dcbf904403e8b4dfdae292cf4262b9397
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openssl/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 8b3454bf3f6b..1fc17df01a32 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -126,6 +126,7 @@ let
           aarch64-darwin = "./Configure darwin64-arm64-cc";
           x86_64-linux = "./Configure linux-x86_64";
           x86_64-solaris = "./Configure solaris64-x86_64-gcc";
+          powerpc-linux = "./Configure linux-ppc";
           powerpc64-linux = "./Configure linux-ppc64";
           riscv32-linux = "./Configure ${
             if lib.versionAtLeast version "3.2" then "linux32-riscv32" else "linux-latomic"
