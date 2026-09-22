From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metee: 6.2.5 -> 6.2.6
Date: Tue, 22 Sep 2026 15:01:32 +0000
Message-ID: <565884.patch.f7e197bc7900@nixpkgs.nixlore.dev>
In-Reply-To: <565884@nixpkgs.nixlore.dev>
References: <565884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565884/commits/f7e197bc79006db24cc5a4726c027497d7093f12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/metee/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/metee/package.nix b/pkgs/by-name/me/metee/package.nix
index 2c2aaf5c03ea..6e91a67abbdf 100644
--- a/pkgs/by-name/me/metee/package.nix
+++ b/pkgs/by-name/me/metee/package.nix
@@ -7,12 +7,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "metee";
-  version = "6.2.5";
+  version = "6.2.6";
   src = fetchFromGitHub {
     owner = "intel";
     repo = "metee";
     tag = finalAttrs.version;
-    hash = "sha256-ecI6XmIM3VK9+xcbvc5mB22Yg0f/mcUwNpFtJSoP4Gk=";
+    hash = "sha256-oBXc+wcCDw6+PVHKMnhU+4fZYNb1EQ1yUyDYfZzSPaI=";
   };
 
   nativeBuildInputs = [ cmake ];
