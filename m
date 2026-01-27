From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] unigine-heaven: fix source hash
Date: Tue, 27 Jan 2026 07:00:27 +0000
Message-ID: <484298.patch.56136f8fc060@nixpkgs.nixlore.dev>
In-Reply-To: <484298@nixpkgs.nixlore.dev>
References: <484298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484298/commits/56136f8fc0601de0c637e1d6b472e51d2588ef6f
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the download file without a version bump.

Fixes #478672
---
 pkgs/by-name/un/unigine-heaven/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 9b3e3e22e86b..86fac20ca258 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation {
 
   src = fetchurl {
     url = "https://assets.unigine.com/d/Unigine_Heaven-${version}.run";
-    sha256 = "19rndwwxnb9k2nw9h004hyrmr419471s0fp25yzvvc6rkd521c0v";
+    hash = "sha256-UtsuXe3VYh18K/qTa0gsCnzGmzBhYnjvGZUT1JTY45c=";
   };
 
   installPhase = ''
