From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zi: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:29:48 +0000
Message-ID: <557778.patch.365f8ef02290@nixpkgs.nixlore.dev>
In-Reply-To: <557778@nixpkgs.nixlore.dev>
References: <557778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557778/commits/365f8ef0229075cb11d38318c97ffb7bc1544c36
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/zi/zi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zi/zi/package.nix b/pkgs/by-name/zi/zi/package.nix
index 98c8ee1be38a..1a67e03e578b 100644
--- a/pkgs/by-name/zi/zi/package.nix
+++ b/pkgs/by-name/zi/zi/package.nix
@@ -7,7 +7,7 @@
 
 stdenvNoCC.mkDerivation {
   pname = "zi";
-  version = "unstable-2022-04-09";
+  version = "1.0.0-unstable-2022-04-09";
   src = fetchFromGitHub {
     owner = "z-shell";
     repo = "zi";
