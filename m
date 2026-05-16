From: "DashieTM" <fabio.lenherr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emboss: use gnu17 for build
Date: Sat, 16 May 2026 13:36:21 +0000
Message-ID: <520920.patch.cbd1ea2a4838@nixpkgs.nixlore.dev>
In-Reply-To: <520920@nixpkgs.nixlore.dev>
References: <520920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520920/commits/cbd1ea2a4838b7a2008baba977a42ab41ecb4acc
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emboss/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/em/emboss/package.nix b/pkgs/by-name/em/emboss/package.nix
index 28155d4376bd..2f8b19f7b25d 100644
--- a/pkgs/by-name/em/emboss/package.nix
+++ b/pkgs/by-name/em/emboss/package.nix
@@ -20,6 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "7184a763d39ad96bb598bfd531628a34aa53e474db9e7cac4416c2a40ab10c6e";
   };
 
+  env = {
+    NIX_CFLAGS_COMPILE = "-std=gnu17";
+  };
+
   buildInputs = [
     readline
     perl
