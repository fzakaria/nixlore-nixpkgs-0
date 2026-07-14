From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cef-binary: 149.0.5 -> 151.3.16
Date: Tue, 14 Jul 2026 16:45:59 +0000
Message-ID: <541867.patch.8559b58434eb@nixpkgs.nixlore.dev>
In-Reply-To: <541867@nixpkgs.nixlore.dev>
References: <541867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541867/commits/8559b58434eb136d1892aa68ea6d680dcb4f3cff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/cef-binary/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 1e6c30859bf6..2d2ef6d5b7bd 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -29,13 +29,13 @@
   libx11,
   libxshmfence,
   libxcb,
-  version ? "149.0.5",
-  gitRevision ? "6770623",
-  chromiumVersion ? "149.0.7827.197",
+  version ? "151.3.16",
+  gitRevision ? "be1e15d",
+  chromiumVersion ? "151.0.7922.109",
   buildType ? "Release",
   srcHashes ? {
-    aarch64-linux = "sha256-cBAvcvs1rAg5EKJkCt81RZYupCWpUNIC/nLt3PJow7Q=";
-    x86_64-linux = "sha256-OPGMBJmvvLiLdBDniBQwx7LmTGGI59AcesJdILSeqcs=";
+    aarch64-linux = "sha256-gRYcEylZAUvKTOmV1zw9TyiEkv6FZ0vhVT1mLwne57k=";
+    x86_64-linux = "sha256-6usxPmA53kZIVYk9KHxNXrTscSaXjqg8YWS/SiPcAXo=";
   },
 }:
 
