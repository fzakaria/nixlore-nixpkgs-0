From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smpq: 1.6 -> 1.7
Date: Mon, 19 Jan 2026 23:55:45 +0000
Message-ID: <481797.patch.8706981538d4@nixpkgs.nixlore.dev>
In-Reply-To: <481797@nixpkgs.nixlore.dev>
References: <481797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481797/commits/8706981538d4a8075227de5dd23361cb5b426940
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smpq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smpq/package.nix b/pkgs/by-name/sm/smpq/package.nix
index 0048797bfe04..a1af0e9e6c0a 100644
--- a/pkgs/by-name/sm/smpq/package.nix
+++ b/pkgs/by-name/sm/smpq/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "smpq";
-  version = "1.6";
+  version = "1.7";
 
   src = fetchurl {
     url = "https://launchpad.net/smpq/trunk/${finalAttrs.version}/+download/smpq_${finalAttrs.version}.orig.tar.gz";
-    hash = "sha256-tdLcil3oYptx7l02ErboTYhBi4bFzTm6MV6esEYvGMs=";
+    hash = "sha256-ufmfE7Ma2qeS4yCgKkBaMiy3ZprUhHgb8v/+/790neI=";
   };
 
   cmakeFlags = [
