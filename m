From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] weaviate: 1.30.5 -> 1.30.23
Date: Mon, 29 Dec 2025 14:15:16 +0000
Message-ID: <475054.patch.c1504089516c@nixpkgs.nixlore.dev>
In-Reply-To: <475054@nixpkgs.nixlore.dev>
References: <475054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475054/commits/c1504089516cae7029b196f3cf560db2399e96cc
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-67819 and CVE-2025-67818.
https://weaviate.io/blog/weaviate-security-release-november-2025

Changes:
https://github.com/weaviate/weaviate/releases/tag/v1.30.23
https://github.com/weaviate/weaviate/releases/tag/v1.30.22
https://github.com/weaviate/weaviate/releases/tag/v1.30.21
https://github.com/weaviate/weaviate/releases/tag/v1.30.20
https://github.com/weaviate/weaviate/releases/tag/v1.30.19
https://github.com/weaviate/weaviate/releases/tag/v1.30.18
https://github.com/weaviate/weaviate/releases/tag/v1.30.17
https://github.com/weaviate/weaviate/releases/tag/v1.30.16
https://github.com/weaviate/weaviate/releases/tag/v1.30.15
https://github.com/weaviate/weaviate/releases/tag/v1.30.14
https://github.com/weaviate/weaviate/releases/tag/v1.30.13
https://github.com/weaviate/weaviate/releases/tag/v1.30.12
https://github.com/weaviate/weaviate/releases/tag/v1.30.11
https://github.com/weaviate/weaviate/releases/tag/v1.30.10
https://github.com/weaviate/weaviate/releases/tag/v1.30.9
https://github.com/weaviate/weaviate/releases/tag/v1.30.8
https://github.com/weaviate/weaviate/releases/tag/v1.30.7
https://github.com/weaviate/weaviate/releases/tag/v1.30.6

Not-cherry-picked-because: unstable is using the 1.33.x branch
---
 pkgs/by-name/we/weaviate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/we/weaviate/package.nix b/pkgs/by-name/we/weaviate/package.nix
index 42b438bc2c57..43eca17d901a 100644
--- a/pkgs/by-name/we/weaviate/package.nix
+++ b/pkgs/by-name/we/weaviate/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule rec {
   pname = "weaviate";
-  version = "1.30.5";
+  version = "1.30.23";
 
   src = fetchFromGitHub {
     owner = "weaviate";
     repo = "weaviate";
     rev = "v${version}";
-    hash = "sha256-35wvIAt9VeF5poVYwOen+WAhO1uQusMH7/V9Czz8s+A=";
+    hash = "sha256-WFppKjGz0OOX4fxubtbSh5GqMey5sY1SEnPRuWa/sEI=";
   };
 
-  vendorHash = "sha256-W2n9qET1D1xuNrmBAyjTPljouhVPtld4z9Xcar0EfWY=";
+  vendorHash = "sha256-sILHOIqHZmpn+HA0YJxTz3nlTwburyl6t48AxfLJ+eg=";
 
   subPackages = [ "cmd/weaviate-server" ];
 
