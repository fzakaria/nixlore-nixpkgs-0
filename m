From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwin: 0.7.0 -> 0.8.0
Date: Tue, 17 Feb 2026 01:17:20 +0000
Message-ID: <491232.patch.6a40a7876aaf@nixpkgs.nixlore.dev>
In-Reply-To: <491232@nixpkgs.nixlore.dev>
References: <491232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491232/commits/6a40a7876aaf6637956698646fada3cd74797aee
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xw/xwin/package.nix | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/xw/xwin/package.nix b/pkgs/by-name/xw/xwin/package.nix
index d1cf0bcb63ad..47efc7314a7c 100644
--- a/pkgs/by-name/xw/xwin/package.nix
+++ b/pkgs/by-name/xw/xwin/package.nix
@@ -8,30 +8,23 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "xwin";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchFromGitHub {
     owner = "Jake-Shadle";
     repo = "xwin";
     tag = finalAttrs.version;
-    hash = "sha256-p7rrZ2yxSpGKNuddcSO2wlvsIFj8LYG91tCK1mWO+NY=";
+    hash = "sha256-alD8hX1CqtVlkoUhD/C4APWlmUaV7WsZgCYdH39cc5s=";
   };
 
-  cargoHash = "sha256-e2uYAE2veYDNZpHr40bpIbplg7orW8oIxgZORhPpbFY=";
+  cargoHash = "sha256-btcamYbahRRsI/OCCg2YjZ/x6qslKfjjto8QXyYfKI4=";
 
   strictDeps = true;
   nativeBuildInputs = [
     pkg-config
   ];
 
-  buildInputs = [
-    openssl
-  ];
-
   buildNoDefaultFeatures = true;
-  buildFeatures = [
-    "native-tls"
-  ];
 
   doCheck = true;
   # Requires network access
