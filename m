From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bazel-gazelle: 0.51.3 -> 0.52.2
Date: Thu, 23 Jul 2026 04:09:43 +0000
Message-ID: <544761.patch.260d761ba03e@nixpkgs.nixlore.dev>
In-Reply-To: <544761@nixpkgs.nixlore.dev>
References: <544761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544761/commits/260d761ba03e79883176dbbde653c539400793db
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bazel-gazelle/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/bazel-gazelle/package.nix b/pkgs/by-name/ba/bazel-gazelle/package.nix
index 24e3c6c62f0e..08a978613778 100644
--- a/pkgs/by-name/ba/bazel-gazelle/package.nix
+++ b/pkgs/by-name/ba/bazel-gazelle/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "bazel-gazelle";
-  version = "0.51.3";
+  version = "0.52.2";
 
   src = fetchFromGitHub {
     owner = "bazel-contrib";
     repo = "bazel-gazelle";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ooqk4xutkjXoy9Irikos/53+6Mhdh3+WmJF7vo3JVFw=";
+    hash = "sha256-0ovtpE9+YF9bql010CYOEngDIzRbmikSWuhV1+UEuf0=";
   };
 
   vendorHash = null;
