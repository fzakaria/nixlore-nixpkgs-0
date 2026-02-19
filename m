From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/45] telepathy-glib: move env vars into env for structuredAttrs
Date: Thu, 19 Feb 2026 16:37:10 +0000
Message-ID: <492165.patch.c2b6f72cc97c@nixpkgs.nixlore.dev>
In-Reply-To: <492165@nixpkgs.nixlore.dev>
References: <492165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492165/commits/c2b6f72cc97c45b16bb3447d3ccf08b4f357fc65
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/telepathy-glib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/telepathy-glib/package.nix b/pkgs/by-name/te/telepathy-glib/package.nix
index def1350fefff..ad602c4e47da 100644
--- a/pkgs/by-name/te/telepathy-glib/package.nix
+++ b/pkgs/by-name/te/telepathy-glib/package.nix
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--enable-vala-bindings"
   ];
 
-  LC_ALL = "en_US.UTF-8";
+  env.LC_ALL = "en_US.UTF-8";
 
   enableParallelBuilding = true;
 
