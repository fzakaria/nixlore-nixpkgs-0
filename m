From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] libchdr: use structured attributes
Date: Wed, 22 Apr 2026 17:33:56 +0000
Message-ID: <512469.patch.c76d4bc88ba0@nixpkgs.nixlore.dev>
In-Reply-To: <512469@nixpkgs.nixlore.dev>
References: <512469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512469/commits/c76d4bc88ba073d44a102749ee5f0454c6bf9bb9
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libchdr/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libchdr/package.nix b/pkgs/by-name/li/libchdr/package.nix
index 453c20d9382c..f888b68d78dc 100644
--- a/pkgs/by-name/li/libchdr/package.nix
+++ b/pkgs/by-name/li/libchdr/package.nix
@@ -9,6 +9,8 @@
 }:
 
 stdenv.mkDerivation {
+  __structuredAttrs = true;
+
   pname = "libchdr";
   version = "0-unstable-2025-12-27";
 
