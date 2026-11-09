From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jffi: 1.4.4 -> 1.4.7
Date: Mon, 09 Nov 2026 15:34:21 +0000
Message-ID: <585532.patch.6196d906471f@nixpkgs.nixlore.dev>
In-Reply-To: <585532@nixpkgs.nixlore.dev>
References: <585532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585532/commits/6196d906471f15647f9c521e97de7b54bbfc946a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jf/jffi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jf/jffi/package.nix b/pkgs/by-name/jf/jffi/package.nix
index 3668319c56f1..bd21cb408614 100644
--- a/pkgs/by-name/jf/jffi/package.nix
+++ b/pkgs/by-name/jf/jffi/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jffi";
-  version = "1.4.4";
+  version = "1.4.7";
 
   src = fetchFromGitHub {
     owner = "jnr";
     repo = "jffi";
     rev = "jffi-${finalAttrs.version}";
-    hash = "sha256-x8g9o2OHZCIWxsCE7jdF5JRdkpaGh3kBRscxGYGoyYA=";
+    hash = "sha256-VmL1TydJOrbgosSyh2FK7h3pe5NSjOqCnzbbTlXbGhA=";
   };
 
   nativeBuildInputs = [
