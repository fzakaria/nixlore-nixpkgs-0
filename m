From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libajantv2: enable structuredAttrs
Date: Sat, 05 Dec 2026 14:24:50 +0000
Message-ID: <597947.patch.c4da0bbd367b@nixpkgs.nixlore.dev>
In-Reply-To: <597947@nixpkgs.nixlore.dev>
References: <597947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597947/commits/c4da0bbd367b6bd805f93f7a1d7c409ee6ecb494
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libajantv2/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/li/libajantv2/package.nix b/pkgs/by-name/li/libajantv2/package.nix
index 486040f1e030..dc19fdb5ac3f 100644
--- a/pkgs/by-name/li/libajantv2/package.nix
+++ b/pkgs/by-name/li/libajantv2/package.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (linuxPackages) ajantv2;
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "AJA NTV2 Open Source Static Libs and Headers for building applications that only wish to statically link against";
     homepage = "https://github.com/aja-video/libajantv2";
