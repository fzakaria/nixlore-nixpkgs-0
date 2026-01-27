From: "Amaan Qureshi" <git@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] unigine-valley: fix source hash
Date: Tue, 27 Jan 2026 07:00:28 +0000
Message-ID: <484298.patch.4413ea9c6c1a@nixpkgs.nixlore.dev>
In-Reply-To: <484298@nixpkgs.nixlore.dev>
References: <484298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484298/commits/4413ea9c6c1a9bafd6052692a913c6ba5a8b5384
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream changed the download file without a version bump.
---
 pkgs/by-name/un/unigine-valley/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index 1d6625cbc727..4fc86d00920d 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://assets.unigine.com/d/Unigine_Valley-${version}.run";
-    sha256 = "sha256-XwyL0kMRGFURgrq79fHCD7FOekB4lpckDcr1RkQ2YPQ=";
+    hash = "sha256-L7R6nEXQbLTEi76VUoUyhS2LFeTdgdaTaIQVWGn/1+8=";
   };
 
   sourceRoot = "Unigine_Valley-${version}";
