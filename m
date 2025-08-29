From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qdldl: 0.1.8 -> 0.1.9
Date: Fri, 29 Aug 2025 04:40:06 +0000
Message-ID: <438123.patch.6dafc8bc69a1@nixpkgs.nixlore.dev>
In-Reply-To: <438123@nixpkgs.nixlore.dev>
References: <438123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438123/commits/6dafc8bc69a1677f111a5403e5fb891b87583398
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qd/qdldl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qd/qdldl/package.nix b/pkgs/by-name/qd/qdldl/package.nix
index b48088f8ab4b..bacdab3305e5 100644
--- a/pkgs/by-name/qd/qdldl/package.nix
+++ b/pkgs/by-name/qd/qdldl/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qdldl";
-  version = "0.1.8";
+  version = "0.1.9";
 
   src = fetchFromGitHub {
     owner = "osqp";
     repo = "qdldl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-qCeOs4UjZLuqlbiLgp6BMxvw4niduCPDOOqFt05zi2E=";
+    hash = "sha256-pRlxqy5G8mxKXTIn4ruV/95TzpzNB/ArJX+WrEJRqW4=";
   };
 
   nativeBuildInputs = [
