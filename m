From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 2.7.1 -> 2.7.2
Date: Wed, 19 Aug 2026 02:57:06 +0000
Message-ID: <554157.patch.f61fcdb30972@nixpkgs.nixlore.dev>
In-Reply-To: <554157@nixpkgs.nixlore.dev>
References: <554157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554157/commits/f61fcdb30972b4f197e6567dccc99dfa0dc11ce1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index a8bb553824e4..c733d1a2eb3c 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -18,14 +18,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cobang";
-  version = "2.7.1";
+  version = "2.7.2";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DQxbZQyzCN1N3/TmRSlakuyNJKagvjdVKVEXG+tP4sA=";
+    hash = "sha256-7otVlXrw6UiAKXM0MbeYyU3iPTj4Y9MClzuC+/uU9v0=";
   };
 
   nativeBuildInputs = [
