From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-judge: 1.14.1 -> 1.14.2
Date: Sat, 28 Nov 2026 11:08:59 +0000
Message-ID: <594537.patch.ab0987d34550@nixpkgs.nixlore.dev>
In-Reply-To: <594537@nixpkgs.nixlore.dev>
References: <594537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594537/commits/ab0987d34550463f6128e216a828eefbc472982d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-judge/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/go-judge/package.nix b/pkgs/by-name/go/go-judge/package.nix
index 26b2a19cc7b7..631670ff5fd0 100644
--- a/pkgs/by-name/go/go-judge/package.nix
+++ b/pkgs/by-name/go/go-judge/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "go-judge";
-  version = "1.14.1";
+  version = "1.14.2";
 
   src = fetchFromGitHub {
     owner = "criyle";
     repo = "go-judge";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-jRgjM+sPrAbJvVMoll8IGrnmIcmbhB0EMdgMruvsy3M=";
+    hash = "sha256-69qYe7nhSWI9x2hScjuW7Meu6jsDoPF9pqM3I9CQq9Y=";
   };
 
-  vendorHash = "sha256-E1F/D4xZ0XZr8z3Hkjuxzj6s6iIlENjwvkzZyGEJ6wU=";
+  vendorHash = "sha256-/bJ6oEhsFWJmQublC+Bwy5267Rvhi6A/jW+2sTJTrFc=";
 
   tags = [
     "nomsgpack"
