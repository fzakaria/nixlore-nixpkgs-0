From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slirp4netns: 1.3.5 -> 1.3.6
Date: Sat, 03 Oct 2026 03:12:45 +0000
Message-ID: <569655.patch.dfbe27c2b0ac@nixpkgs.nixlore.dev>
In-Reply-To: <569655@nixpkgs.nixlore.dev>
References: <569655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569655/commits/dfbe27c2b0ac0ef5c90335c85067f5181f3bb0ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/slirp4netns/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sl/slirp4netns/package.nix b/pkgs/by-name/sl/slirp4netns/package.nix
index 8e4ab1ede49a..31cf8841be9e 100644
--- a/pkgs/by-name/sl/slirp4netns/package.nix
+++ b/pkgs/by-name/sl/slirp4netns/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "slirp4netns";
-  version = "1.3.5";
+  version = "1.3.6";
 
   src = fetchFromGitHub {
     owner = "rootless-containers";
     repo = "slirp4netns";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-puLH2FtbtAYsBAbvOzGo/orBWMxLSr3VQ9+Lsq/aQVM=";
+    sha256 = "sha256-vjOIIIlOmidAgkZEiwO9rXAKQUOMFNe8NROBOF5nJQ8=";
   };
 
   nativeBuildInputs = [
