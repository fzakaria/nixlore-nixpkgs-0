From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-outline: fix version; use structuredAttrs, hash
Date: Sun, 23 Aug 2026 00:35:44 +0000
Message-ID: <555562.patch.05ae2769f58e@nixpkgs.nixlore.dev>
In-Reply-To: <555562@nixpkgs.nixlore.dev>
References: <555562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555562/commits/05ae2769f58e1e202b4c0c2d9341f1fbb81cfafc
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-outline/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-outline/package.nix b/pkgs/by-name/go/go-outline/package.nix
index 436497a1a6aa..738d5d86d689 100644
--- a/pkgs/by-name/go/go-outline/package.nix
+++ b/pkgs/by-name/go/go-outline/package.nix
@@ -6,13 +6,15 @@
 
 buildGoModule {
   pname = "go-outline";
-  version = "unstable-2021-06-08";
+  version = "1.0.0-unstable-2021-06-08";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ramya-rao-a";
     repo = "go-outline";
     rev = "9736a4bde949f321d201e5eaa5ae2bcde011bf00";
-    sha256 = "sha256-5ns6n1UO9kRSw8iio4dmJDncsyvFeN01bjxHxQ9Fae4=";
+    hash = "sha256-5ns6n1UO9kRSw8iio4dmJDncsyvFeN01bjxHxQ9Fae4=";
   };
 
   vendorHash = "sha256-jYYtSXdJd2eUc80UfwRRMPcX6tFiXE3LbxV3NAdKVKE=";
