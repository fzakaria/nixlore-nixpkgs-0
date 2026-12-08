From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netplan: 1.2.2 -> 1.2.3
Date: Tue, 08 Dec 2026 04:58:17 +0000
Message-ID: <599066.patch.1cfcbd766c6b@nixpkgs.nixlore.dev>
In-Reply-To: <599066@nixpkgs.nixlore.dev>
References: <599066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599066/commits/1cfcbd766c6bf7f63ff2b84d1b86ddef2d4d9165
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netplan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netplan/package.nix b/pkgs/by-name/ne/netplan/package.nix
index a4f43bf2bb3e..a171a1e2bc3c 100644
--- a/pkgs/by-name/ne/netplan/package.nix
+++ b/pkgs/by-name/ne/netplan/package.nix
@@ -29,13 +29,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "netplan";
-  version = "1.2.2";
+  version = "1.2.3";
 
   src = fetchFromGitHub {
     owner = "canonical";
     repo = "netplan";
     rev = finalAttrs.version;
-    hash = "sha256-3gvTQGQxQoQWfrcsVEF0ekdCjldRL6gh3k23NIXXZCQ=";
+    hash = "sha256-mtbumlY0thd8Cs3SIVPPcfNjK5T6oxHGqO8mwAyUjxg=";
   };
 
   strictDeps = true;
