From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jonquil: 0.3.1 -> 0.3.2
Date: Sat, 13 Jun 2026 15:20:54 +0000
Message-ID: <531395.patch.8152fbe97482@nixpkgs.nixlore.dev>
In-Reply-To: <531395@nixpkgs.nixlore.dev>
References: <531395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531395/commits/8152fbe97482fd71144d4f3f50aa9c70d01f25c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/jonquil/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jo/jonquil/package.nix b/pkgs/by-name/jo/jonquil/package.nix
index 2792576f817b..141fa3822da8 100644
--- a/pkgs/by-name/jo/jonquil/package.nix
+++ b/pkgs/by-name/jo/jonquil/package.nix
@@ -21,13 +21,13 @@ assert (
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jonquil";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "toml-f";
     repo = "jonquil";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-xKL3EWZaHdMAuUK7pL2vjfRk8Fq2uNL65TrGUyFQ5cc=";
+    hash = "sha256-eu5+cVvIF8AXye8zrcfaHoQzd+7bx6q9KtFuH5w2sFc=";
   };
 
   patches = [
