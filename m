From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exfatprogs: split man output
Date: Fri, 23 Jan 2026 10:09:55 +0000
Message-ID: <483001.patch.d3d08aeb1e73@nixpkgs.nixlore.dev>
In-Reply-To: <483001@nixpkgs.nixlore.dev>
References: <483001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483001/commits/d3d08aeb1e733a584d2a46593e4c73034c346ac3
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exfatprogs/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ex/exfatprogs/package.nix b/pkgs/by-name/ex/exfatprogs/package.nix
index 26ea0b9d31c0..092a03bde873 100644
--- a/pkgs/by-name/ex/exfatprogs/package.nix
+++ b/pkgs/by-name/ex/exfatprogs/package.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
     file
   ];
 
+  outputs = [
+    "out"
+    "man"
+  ];
+
   meta = {
     description = "exFAT filesystem userspace utilities";
     homepage = "https://github.com/exfatprogs/exfatprogs";
