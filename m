From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tftp-hpa: fix version name to comply with nixpkgs conventions
Date: Sat, 03 Jan 2026 16:48:17 +0000
Message-ID: <476648.patch.a5f04744f2ea@nixpkgs.nixlore.dev>
In-Reply-To: <476648@nixpkgs.nixlore.dev>
References: <476648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476648/commits/a5f04744f2eac975ef1757eb0589b082301b34e4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From https://github.com/NixOS/nixpkgs/tree/master/pkgs#versioning:
> *If a package is a commit from a repository without a version
assigned, then the version attribute should be the latest upstream
version preceding that commit, followed by -unstable- and the date of
the (fetched) commit*

Thanksfully, This is [the single instance `untagged` in
nixpkgs](https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20%22-untagged-%22&type=code).

It seems to have been introduced within this pr:
- https://github.com/NixOS/nixpkgs/pull/369712
---
 pkgs/by-name/tf/tftp-hpa/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tf/tftp-hpa/package.nix b/pkgs/by-name/tf/tftp-hpa/package.nix
index 93a1fe5cc4d9..fd7b9d636feb 100644
--- a/pkgs/by-name/tf/tftp-hpa/package.nix
+++ b/pkgs/by-name/tf/tftp-hpa/package.nix
@@ -8,7 +8,7 @@
 
 stdenv.mkDerivation {
   pname = "tftp-hpa";
-  version = "5.2-untagged-2024-06-10";
+  version = "5.2-unstable-2024-06-10";
   src = fetchgit {
     url = "git://git.kernel.org/pub/scm/network/tftp/tftp-hpa.git";
     hash = "sha256-lTMldYO/cZdLj0UjOPPBHfYf2GBG0O+5lhP9ikqn3tY=";
