From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfat: split man output
Date: Fri, 23 Jan 2026 10:08:20 +0000
Message-ID: <482999.patch.ea4f7586620a@nixpkgs.nixlore.dev>
In-Reply-To: <482999@nixpkgs.nixlore.dev>
References: <482999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482999/commits/ea4f7586620aa407c52d3d18e62fecb33a0f1e71
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfat/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ex/exfat/package.nix b/pkgs/by-name/ex/exfat/package.nix
index 33ae9f27de82..77dd66b107fb 100644
--- a/pkgs/by-name/ex/exfat/package.nix
+++ b/pkgs/by-name/ex/exfat/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [ fuse ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "Free exFAT file system implementation";
     inherit (src.meta) homepage;
