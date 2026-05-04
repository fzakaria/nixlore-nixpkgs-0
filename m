From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] loadwatch: 1.1-4-g868bd29 -> 1.1-unstable-2026-05-04
Date: Mon, 04 May 2026 13:26:56 +0000
Message-ID: <516512.patch.c08c337fa7de@nixpkgs.nixlore.dev>
In-Reply-To: <516512@nixpkgs.nixlore.dev>
References: <516512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516512/commits/c08c337fa7de4a271eaa77427c2e9d5981b0a04a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/loadwatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lo/loadwatch/package.nix b/pkgs/by-name/lo/loadwatch/package.nix
index d3db7c30cd5b..2b71539c1fb0 100644
--- a/pkgs/by-name/lo/loadwatch/package.nix
+++ b/pkgs/by-name/lo/loadwatch/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "loadwatch";
-  version = "1.1-4-g868bd29";
+  version = "1.1-unstable-2026-05-04";
 
   src = fetchFromSourcehut {
     owner = "~woffs";
     repo = "loadwatch";
-    hash = "sha256-/4kfGdpYJWQyb7mRaVUpyQQC5VP96bDsBDfM3XhcJXw=";
-    rev = finalAttrs.version;
+    rev = "f79b9cfad44a9f24aaab69cfad85a9ea14252b79";
+    hash = "sha256-CNf3NpTbTfFQDg0G/I7ydH7ML4YNd8TlvPv8+RVa/sI=";
   };
 
   makeFlags = [ "bindir=$(out)/bin" ];
