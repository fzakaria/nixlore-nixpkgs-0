From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] benthos: 4.84.0 -> 4.86.0
Date: Sun, 29 Nov 2026 12:19:36 +0000
Message-ID: <595010.patch.080ac56e7a53@nixpkgs.nixlore.dev>
In-Reply-To: <595010@nixpkgs.nixlore.dev>
References: <595010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595010/commits/080ac56e7a53d8db1d564f1034fa1e6b18460d1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/benthos/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/be/benthos/package.nix b/pkgs/by-name/be/benthos/package.nix
index 5e64e42a4a99..630cad20b270 100644
--- a/pkgs/by-name/be/benthos/package.nix
+++ b/pkgs/by-name/be/benthos/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "benthos";
-  version = "4.84.0";
+  version = "4.86.0";
 
   src = fetchFromGitHub {
     owner = "redpanda-data";
     repo = "benthos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Tt4xXaILGCKfSrRi0oY90OfJhroaBrgR68EIO6UKHM0=";
+    hash = "sha256-TNFtvU+YgBq+wVcec5uTJB6US+Fn5xK2E3DN35KMUIg=";
   };
 
   proxyVendor = true;
@@ -22,7 +22,7 @@ buildGoModule (finalAttrs: {
     "cmd/benthos"
   ];
 
-  vendorHash = "sha256-qE6D6PwTr+AD90N2yBArrMaV+VX0s92VAloxeolraPE=";
+  vendorHash = "sha256-LnyIQv19/ITcYEoUK5LoBX2qQKqbeMdcCmwwhlKqrPo=";
 
   #  doCheck = false;
 
