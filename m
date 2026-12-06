From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xastir: 2.2.4 -> 2.2.6
Date: Sun, 06 Dec 2026 01:01:07 +0000
Message-ID: <598152.patch.93b67427a79b@nixpkgs.nixlore.dev>
In-Reply-To: <598152@nixpkgs.nixlore.dev>
References: <598152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598152/commits/93b67427a79b484bea52c49de74347b41290cf51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xastir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index 27edbb649c6a..be8a54205467 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xastir";
-  version = "2.2.4";
+  version = "2.2.6";
 
   src = fetchFromGitHub {
     owner = "xastir";
     repo = "xastir";
     tag = "Release-${finalAttrs.version}";
-    hash = "sha256-OwP0vmxOZOyCu5L2WLfDJYFRCZ2XitjPY0Dpi9oR310=";
+    hash = "sha256-jX9n/d1MvAVLSJmR0HVjjcaCXrBfMrW4uidbWLre9Qk=";
   };
 
   nativeBuildInputs = [
