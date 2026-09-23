From: "Luke Granger-Brown" <lukegb@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] envoy: 1.36.5 -> 1.36.10
Date: Wed, 23 Sep 2026 15:08:07 +0000
Message-ID: <566231.patch.cb10c22a2784@nixpkgs.nixlore.dev>
In-Reply-To: <566231@nixpkgs.nixlore.dev>
References: <566231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566231/commits/cb10c22a2784c36374b674fc5a7e3b976c42c268
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 093b413a8699e50a85aefeaeee36a5a7e83c8922)
---
 pkgs/by-name/en/envoy/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index a61b122769a4..785a1c757e25 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -38,9 +38,9 @@ let
     # However, the version string is more useful for end-users.
     # These are contained in a attrset of their own to make it obvious that
     # people should update both.
-    version = "1.36.5";
-    rev = "41749943780b54b70b510b1b1a4805ae529e174a";
-    hash = "sha256-dT6ehfmW/huuyitqIlYAlEzUE6WrVA39sDKxatkZGaY=";
+    version = "1.36.10";
+    rev = "053a8989382dd91542ecf0cef8f379b9cb761cdd";
+    hash = "sha256-6bGXZfU2JutiriefwBudt46BrJRnwEqQCjYVRjUgyaY=";
   };
 
   # When GO_VERSION changes upstream, update the four sha256 hex strings in the
@@ -54,8 +54,8 @@ let
       depsHash
     else
       {
-        x86_64-linux = "sha256-+oEQV3VfZu+p/f6Sif9pj2AkaA9+u0M8k+czdlcDLXI=";
-        aarch64-linux = "sha256-FcZfRinOd5KO6VnO9cx6ZQxJJ+KCFfB3Nk2k7zMuVU4";
+        x86_64-linux = "sha256-EUPWZ8N8wXtnOle8WMLfdxQEdCnTv1JJSbgG39UOoMc=";
+        aarch64-linux = "sha256-WltewtSjwvmYfZQwYAslCCoBdLY1MyO9jnMC/bCzVeg=";
       }
       .${stdenv.system} or (throw "unsupported system ${stdenv.system}");
 
