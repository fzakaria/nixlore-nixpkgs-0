From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] teavpn2: fix invalid unstable version scheme
Date: Tue, 25 Aug 2026 13:13:58 +0000
Message-ID: <556406.patch.9b7738ee846f@nixpkgs.nixlore.dev>
In-Reply-To: <556406@nixpkgs.nixlore.dev>
References: <556406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556406/commits/9b7738ee846f5824a78495f40325b797dec5a87a
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/te/teavpn2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/te/teavpn2/package.nix b/pkgs/by-name/te/teavpn2/package.nix
index 487ab7cf1cfe..7d7caf5b7ed5 100644
--- a/pkgs/by-name/te/teavpn2/package.nix
+++ b/pkgs/by-name/te/teavpn2/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation {
   pname = "teavpn2";
-  version = "unstable-2023-07-25";
+  version = "0.0.1-rc2-unstable-2023-07-25";
 
   src = fetchFromGitHub {
     owner = "TeaInside";
