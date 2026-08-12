From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] readline: enable structuredAttrs
Date: Wed, 12 Aug 2026 18:01:56 +0000
Message-ID: <551965.patch.405be193df18@nixpkgs.nixlore.dev>
In-Reply-To: <551965@nixpkgs.nixlore.dev>
References: <551965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551965/commits/405be193df186c9779b804daef33a6b36daa0d8d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/readline/8.3.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/readline/8.3.nix b/pkgs/development/libraries/readline/8.3.nix
index f32bf7c36a59..f9d3789834ca 100644
--- a/pkgs/development/libraries/readline/8.3.nix
+++ b/pkgs/development/libraries/readline/8.3.nix
@@ -97,6 +97,8 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s $out/lib/libreadline.so* $out/lib/libreadline.so
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Library for interactive line editing";
 
