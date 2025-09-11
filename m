From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] libchdr: use structured attributes
Date: Thu, 11 Sep 2025 11:25:59 +0000
Message-ID: <442017.patch.c76d4bc88ba0@nixpkgs.nixlore.dev>
In-Reply-To: <442017@nixpkgs.nixlore.dev>
References: <442017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442017/commits/c76d4bc88ba073d44a102749ee5f0454c6bf9bb9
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
 
