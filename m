From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] htmldoc: 1.9.20 -> 1.9.21
Date: Sat, 13 Sep 2025 00:53:47 +0000
Message-ID: <442513.patch.77a6d74595b2@nixpkgs.nixlore.dev>
In-Reply-To: <442513@nixpkgs.nixlore.dev>
References: <442513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442513/commits/77a6d74595b22c9cf1a4dc0b6c3c3de83a22e139
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/htmldoc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/htmldoc/package.nix b/pkgs/by-name/ht/htmldoc/package.nix
index a2652191a926..a61a653af5e8 100644
--- a/pkgs/by-name/ht/htmldoc/package.nix
+++ b/pkgs/by-name/ht/htmldoc/package.nix
@@ -13,12 +13,12 @@
 
 stdenv.mkDerivation rec {
   pname = "htmldoc";
-  version = "1.9.20";
+  version = "1.9.21";
   src = fetchFromGitHub {
     owner = "michaelrsweet";
     repo = "htmldoc";
     rev = "v${version}";
-    hash = "sha256-nEDvG2Q6uMYWyb49EKOZimkOfEavCjvfFgucwi3u64k=";
+    hash = "sha256-MZKXEwJdQzn49JIUm4clqKBTtjKu6tBU5Sdq6ESn1k4=";
   };
 
   nativeBuildInputs = [ pkg-config ];
