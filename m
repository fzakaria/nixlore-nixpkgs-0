From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] outline: 1.6.0 -> 1.6.1
Date: Mon, 23 Mar 2026 21:44:40 +0000
Message-ID: <502828.patch.9545df08c9a8@nixpkgs.nixlore.dev>
In-Reply-To: <502828@nixpkgs.nixlore.dev>
References: <502828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502828/commits/9545df08c9a8ac2558ecd5232327dc1ae86f5b79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/outline/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ou/outline/package.nix b/pkgs/by-name/ou/outline/package.nix
index 65e4aca3dc9c..1e1f4f06797c 100644
--- a/pkgs/by-name/ou/outline/package.nix
+++ b/pkgs/by-name/ou/outline/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "outline";
-  version = "1.6.0";
+  version = "1.6.1";
 
   src = fetchFromGitHub {
     owner = "outline";
     repo = "outline";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tGKnn+pzo9uzHR0L3cmsfnihW/Zd3zGC0Ju0gbA8Srk=";
+    hash = "sha256-T9oMnDYbkT50IOCflL7tay0iUXui7sW+gxddGKOvzbk=";
   };
 
   missingHashes = ./missing-hashes.json;
