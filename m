From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diodon: 1.13.0 -> 1.14.0
Date: Sat, 25 Jul 2026 12:41:53 +0000
Message-ID: <545595.patch.9186f602e080@nixpkgs.nixlore.dev>
In-Reply-To: <545595@nixpkgs.nixlore.dev>
References: <545595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545595/commits/9186f602e08011e55a7551c772f10fab448dde90
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diodon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/diodon/package.nix b/pkgs/by-name/di/diodon/package.nix
index e487fd5d4f4b..b0b8f74900c6 100644
--- a/pkgs/by-name/di/diodon/package.nix
+++ b/pkgs/by-name/di/diodon/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "diodon";
-  version = "1.13.0";
+  version = "1.14.0";
 
   src = fetchFromGitHub {
     owner = "diodon-dev";
     repo = "diodon";
     tag = finalAttrs.version;
-    hash = "sha256-VCJANasrGmC0jIy8JNNURvmgpL/SLOaVsKo7Pf+X8DQ=";
+    hash = "sha256-lcDJe9uJeDPtVBwh3QzQdRX4/exOl6gLStpQxLiT10M=";
   };
 
   strictDeps = true;
