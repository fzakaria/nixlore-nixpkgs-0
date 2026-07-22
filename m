From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk2: mark deprecated
Date: Wed, 22 Jul 2026 13:37:17 +0000
Message-ID: <544558.patch.94c6d0d4bf4b@nixpkgs.nixlore.dev>
In-Reply-To: <544558@nixpkgs.nixlore.dev>
References: <544558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544558/commits/94c6d0d4bf4bdc2e93174df69f3015637abb49ca
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk2/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 3f05469c1afc..8324d6b195e3 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -175,5 +175,8 @@ stdenv.mkDerivation (finalAttrs: {
       "gdk-x11-2.0"
       "gtk+-x11-2.0"
     ];
+    problems.deprecated = {
+      message = "The final release of GTK2 has been 2.24.33 in December 2020. It has since been unmaintained.";
+    };
   };
 })
