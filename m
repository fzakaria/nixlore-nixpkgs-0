From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typescript-go: 0-unstable-2026-01-08 -> 0-unstable-2026-01-14
Date: Thu, 15 Jan 2026 03:07:52 +0000
Message-ID: <480241.patch.1b1b4275495c@nixpkgs.nixlore.dev>
In-Reply-To: <480241@nixpkgs.nixlore.dev>
References: <480241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480241/commits/1b1b4275495c4d12ebf4564f73a3d30d69500880
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typescript-go/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typescript-go/package.nix b/pkgs/by-name/ty/typescript-go/package.nix
index 0e14c5041266..96c62a6e7090 100644
--- a/pkgs/by-name/ty/typescript-go/package.nix
+++ b/pkgs/by-name/ty/typescript-go/package.nix
@@ -10,13 +10,13 @@ let
 in
 buildGoModule {
   pname = "typescript-go";
-  version = "0-unstable-2026-01-08";
+  version = "0-unstable-2026-01-14";
 
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "typescript-go";
-    rev = "ceefddd3b46e03cb98c0bf088676d7b6be6021a1";
-    hash = "sha256-IWaqL55dK3HEv6DTSjuQObKNgSEfvBdiD9RmfDSaQ0M=";
+    rev = "f5bcdfc02e6527b774418a26ee817c4397da8546";
+    hash = "sha256-tNpRCXj/QoYP2uw7nWaQZAnQtktYgVfZZ1/L+N+/xys=";
     fetchSubmodules = false;
   };
 
