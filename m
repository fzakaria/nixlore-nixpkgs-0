From: "RaHoni" <honisuess@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jameica: jameica now has version 2.12.0 tagged
Date: Wed, 05 Nov 2025 14:35:50 +0000
Message-ID: <458836.patch.a97ad4bf5bab@nixpkgs.nixlore.dev>
In-Reply-To: <458836@nixpkgs.nixlore.dev>
References: <458836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458836/commits/a97ad4bf5babed0da2d1625abd60177630c645b2
X-GitHub-Login: RaHoni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in PR #457801 since the tag was added we switch to the tag.
---
 pkgs/by-name/ja/jameica/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ja/jameica/package.nix b/pkgs/by-name/ja/jameica/package.nix
index 9c805d57fbb9..88300186770b 100644
--- a/pkgs/by-name/ja/jameica/package.nix
+++ b/pkgs/by-name/ja/jameica/package.nix
@@ -46,8 +46,7 @@ stdenv.mkDerivation rec {
   src = fetchFromGitHub {
     owner = "willuhn";
     repo = "jameica";
-    # Releases currently happen on branches named like the version number. Rev of the "2.12.0" branch.
-    rev = "b74b160643b18171d2d185b80b60e82a02a75898";
+    tag = version;
     hash = "sha256-7KpQas8ttL2DP+gFH87uLQyx4PMwVQ+FaqXpZBPWV5U=i";
   };
 
