From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] nautilus: enable strictDeps and structuredAttrs
Date: Sun, 06 Dec 2026 15:06:47 +0000
Message-ID: <598338.patch.7d394da3bf3c@nixpkgs.nixlore.dev>
In-Reply-To: <598338@nixpkgs.nixlore.dev>
References: <598338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598338/commits/7d394da3bf3c98be7a5163ca3a513a090b2f09ca
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nautilus/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/na/nautilus/package.nix b/pkgs/by-name/na/nautilus/package.nix
index aee80e18b6e7..9b6a65335ab8 100644
--- a/pkgs/by-name/na/nautilus/package.nix
+++ b/pkgs/by-name/na/nautilus/package.nix
@@ -78,6 +78,9 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
     blueprint-compiler
     desktop-file-utils
