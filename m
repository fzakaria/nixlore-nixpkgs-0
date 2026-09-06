From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgourou: 0.8.9 -> 0.9
Date: Sun, 06 Sep 2026 00:39:19 +0000
Message-ID: <560369.patch.656e23990e49@nixpkgs.nixlore.dev>
In-Reply-To: <560369@nixpkgs.nixlore.dev>
References: <560369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560369/commits/656e23990e49112e16f0d27ea526d2b8c1f994a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgourou/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgourou/package.nix b/pkgs/by-name/li/libgourou/package.nix
index fd5040c53f5c..3c98af896eeb 100644
--- a/pkgs/by-name/li/libgourou/package.nix
+++ b/pkgs/by-name/li/libgourou/package.nix
@@ -12,14 +12,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libgourou";
-  version = "0.8.9";
+  version = "0.9";
 
   src = fetchFromGitea {
     domain = "forge.soutade.fr";
     owner = "soutade";
     repo = "libgourou";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KwDpyWtEsXacCcCbj0QlNucOy/S62NiPocf+G7YINwU=";
+    hash = "sha256-jSZqrWyMqSo6opBo2jVX5QXgUAKhZCsfQmfn1JwNbHs=";
   };
 
   postPatch = ''
