From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 151.3.16 -> 150.0.23
Date: Mon, 02 Nov 2026 19:15:53 +0000
Message-ID: <582363.patch.c052fa3c8851@nixpkgs.nixlore.dev>
In-Reply-To: <582363@nixpkgs.nixlore.dev>
References: <582363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582363/commits/c052fa3c8851360eed5a2f89267c1692cf6f4ed2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 233460413970..f6a62d7f2a63 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -29,13 +29,13 @@
   libx11,
   libxshmfence,
   libxcb,
-  version ? "151.3.16",
-  gitRevision ? "be1e15d",
-  chromiumVersion ? "151.0.7922.109",
+  version ? "150.0.23",
+  gitRevision ? "4ccc4ca",
+  chromiumVersion ? "150.0.7871.287",
   buildType ? "Release",
   srcHashes ? {
-    aarch64-linux = "sha256-gRYcEylZAUvKTOmV1zw9TyiEkv6FZ0vhVT1mLwne57k=";
-    x86_64-linux = "sha256-6usxPmA53kZIVYk9KHxNXrTscSaXjqg8YWS/SiPcAXo=";
+    aarch64-linux = "sha256-rCNa6T0oRqCHLjKdWgHybxV1e3LKnOYNy+qcgzZJhVY=";
+    x86_64-linux = "sha256-Q4+O/ZhJ9+uG4xYz+Issn8DqHNyTEEnlTdRNKB8wCNY=";
   },
 }:
 
