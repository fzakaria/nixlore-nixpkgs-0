From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xemu: 0.8.139 -> 0.8.140
Date: Sun, 06 Dec 2026 00:20:31 +0000
Message-ID: <598141.patch.3bb74a6d7ae2@nixpkgs.nixlore.dev>
In-Reply-To: <598141@nixpkgs.nixlore.dev>
References: <598141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598141/commits/3bb74a6d7ae256c4f7e56fdcb9fe376d97ecac74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xemu/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xe/xemu/package.nix b/pkgs/by-name/xe/xemu/package.nix
index c5234206cc92..b13a09f3fab1 100644
--- a/pkgs/by-name/xe/xemu/package.nix
+++ b/pkgs/by-name/xe/xemu/package.nix
@@ -40,13 +40,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "xemu";
-  version = "0.8.139";
+  version = "0.8.140";
 
   src = fetchFromGitHub {
     owner = "xemu-project";
     repo = "xemu";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/oOUjR7Yc6JkTW4Mia49g1jjOtaku/s0fS/cG8wvZws=";
+    hash = "sha256-o5Jl4BjSa3T9bw414UjkVlvYqHiuCHBT1q/aAnlwU3I=";
 
     nativeBuildInputs = [
       git
