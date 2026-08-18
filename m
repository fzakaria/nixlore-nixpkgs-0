From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-gazelle: 0.52.2 -> 2.0.0-3
Date: Tue, 18 Aug 2026 21:03:59 +0000
Message-ID: <554063.patch.6c7274c39b36@nixpkgs.nixlore.dev>
In-Reply-To: <554063@nixpkgs.nixlore.dev>
References: <554063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554063/commits/6c7274c39b363af73816d8d5db8eea0cb99cded0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-gazelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazel-gazelle/package.nix b/pkgs/by-name/ba/bazel-gazelle/package.nix
index 08a978613778..8a58f2ddafab 100644
--- a/pkgs/by-name/ba/bazel-gazelle/package.nix
+++ b/pkgs/by-name/ba/bazel-gazelle/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bazel-gazelle";
-  version = "0.52.2";
+  version = "2.0.0-3";
 
   src = fetchFromGitHub {
     owner = "bazel-contrib";
     repo = "bazel-gazelle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0ovtpE9+YF9bql010CYOEngDIzRbmikSWuhV1+UEuf0=";
+    hash = "sha256-o/1b5JW088R53D6Ho24e+mYDVdllxDm587d1UNiLHcg=";
   };
 
   vendorHash = null;
