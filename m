From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nix-index: inherit pname, version from nix-index-unwrapped
Date: Thu, 05 Feb 2026 16:52:49 +0000
Message-ID: <487345.patch.147a30cfe467@nixpkgs.nixlore.dev>
In-Reply-To: <487345@nixpkgs.nixlore.dev>
References: <487345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487345/commits/147a30cfe46721dcef8e228146fbbc729ac5f293
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ni/nix-index/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-index/package.nix b/pkgs/by-name/ni/nix-index/package.nix
index 075d3fb8fb3b..7e11396574df 100644
--- a/pkgs/by-name/ni/nix-index/package.nix
+++ b/pkgs/by-name/ni/nix-index/package.nix
@@ -7,7 +7,7 @@
 }:
 
 symlinkJoin {
-  inherit (nix-index-unwrapped) name meta;
+  inherit (nix-index-unwrapped) pname version meta;
 
   paths = [ nix-index-unwrapped ];
 
