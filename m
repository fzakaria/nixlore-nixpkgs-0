From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] giza: 2.0.1 -> 2.0.2
Date: Thu, 15 Oct 2026 14:55:21 +0000
Message-ID: <574491.patch.b2994b4cc49d@nixpkgs.nixlore.dev>
In-Reply-To: <574491@nixpkgs.nixlore.dev>
References: <574491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574491/commits/b2994b4cc49d4d90a09c5f1fc64310f946443f6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/giza/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/giza/package.nix b/pkgs/by-name/gi/giza/package.nix
index 8560d75e2d77..3dd9f9363539 100644
--- a/pkgs/by-name/gi/giza/package.nix
+++ b/pkgs/by-name/gi/giza/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "giza";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchFromGitHub {
     owner = "danieljprice";
     repo = "giza";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-iax/Tefx33nPuNEfikmiNoCjIUNyhyKwQfGxr+DZxr0=";
+    hash = "sha256-m+uCMUeiJTNP6esyRK2KvPI+bLaaoZM+dlIjVf2TNqw=";
   };
 
   nativeBuildInputs = [
