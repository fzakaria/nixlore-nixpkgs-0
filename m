From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] ipinfo: 3.3.2 -> 3.3.4
Date: Sat, 14 Nov 2026 15:40:42 +0000
Message-ID: <588240.patch.a84109bce4b1@nixpkgs.nixlore.dev>
In-Reply-To: <588240@nixpkgs.nixlore.dev>
References: <588240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588240/commits/a84109bce4b1772f74603a6c8b795d3817b17f28
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ipinfo/cli/compare/ipinfo-3.3.2...ipinfo-3.3.4

Changelog: https://github.com/ipinfo/cli/releases/tag/ipinfo-3.3.4
---
 pkgs/by-name/ip/ipinfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ip/ipinfo/package.nix b/pkgs/by-name/ip/ipinfo/package.nix
index 9e21184c787b..7eec4d014014 100644
--- a/pkgs/by-name/ip/ipinfo/package.nix
+++ b/pkgs/by-name/ip/ipinfo/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule rec {
   pname = "ipinfo";
-  version = "3.3.2";
+  version = "3.3.4";
 
   src = fetchFromGitHub {
     owner = "ipinfo";
     repo = "cli";
     tag = "${pname}-${version}";
-    hash = "sha256-/0n6DhJlRvTpS7ed0IM9mcKTLuXPx9Y4TMM4xjijKck=";
+    hash = "sha256-tE174q8eV37N5+Vh/dNb82iM5X1HEk06ObmzuJw+dQs=";
   };
 
   vendorHash = null;
