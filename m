From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lzo: add dev & doc outputs
Date: Wed, 21 Jan 2026 15:48:30 +0000
Message-ID: <482323.patch.a96dd2969418@nixpkgs.nixlore.dev>
In-Reply-To: <482323@nixpkgs.nixlore.dev>
References: <482323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482323/commits/a96dd29694183b17de43c90077a1323764f130d4
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lz/lzo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/lz/lzo/package.nix b/pkgs/by-name/lz/lzo/package.nix
index 3fff59dddc13..bc5de242ebbd 100644
--- a/pkgs/by-name/lz/lzo/package.nix
+++ b/pkgs/by-name/lz/lzo/package.nix
@@ -24,6 +24,12 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
 
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+  ];
+
   meta = {
     description = "Real-time data (de)compression library";
     longDescription = ''
