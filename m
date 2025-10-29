From: "Sergey Volkov" <taranarmo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] julia: add taranarmo to maintainers
Date: Wed, 29 Oct 2025 13:42:23 +0000
Message-ID: <456726.patch.ac8888bd11ea@nixpkgs.nixlore.dev>
In-Reply-To: <456726@nixpkgs.nixlore.dev>
References: <456726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456726/commits/ac8888bd11ea9bc37ac880f73993894d2b892ed3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 0bd32f379562..270b2862ac45 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -122,6 +122,7 @@ stdenv.mkDerivation rec {
       nickcao
       joshniemela
       thomasjm
+      taranarmo
     ];
     platforms = [
       "x86_64-linux"
