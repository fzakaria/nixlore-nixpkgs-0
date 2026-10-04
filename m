From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lemonbar-xft: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:22:23 +0000
Message-ID: <570157.patch.9d6188e199dd@nixpkgs.nixlore.dev>
In-Reply-To: <570157@nixpkgs.nixlore.dev>
References: <570157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570157/commits/9d6188e199dd6a240f21e5d2c427b3e3cf437475
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/le/lemonbar-xft/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/le/lemonbar-xft/package.nix b/pkgs/by-name/le/lemonbar-xft/package.nix
index f288bf4ee0fb..9cf754b87b3f 100644
--- a/pkgs/by-name/le/lemonbar-xft/package.nix
+++ b/pkgs/by-name/le/lemonbar-xft/package.nix
@@ -9,7 +9,7 @@
 
 stdenv.mkDerivation {
   pname = "lemonbar-xft";
-  version = "unstable-2020-09-10";
+  version = "2.0-unstable-2020-09-09";
 
   src = fetchFromGitHub {
     owner = "drscream";
