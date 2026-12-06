From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trzsz-ssh: 0.1.27 -> 0.1.29
Date: Sun, 06 Dec 2026 16:20:01 +0000
Message-ID: <598362.patch.a5495dcda697@nixpkgs.nixlore.dev>
In-Reply-To: <598362@nixpkgs.nixlore.dev>
References: <598362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598362/commits/a5495dcda6971f4ba69ba14b1139e8b1d78186c0
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 465e8d6b95c19750684c9776ab972e171c091e11)
---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index a684f8c62445..1ee41c5b5a35 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "trzsz-ssh";
-  version = "0.1.27";
+  version = "0.1.29";
 
   src = fetchFromGitHub {
     owner = "trzsz";
     repo = "trzsz-ssh";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wiObvHGSJdf8qXO1u7PvLdaQ1cvkLAgmQoGkw3hUMkQ=";
+    hash = "sha256-/C3YAb9ui824ICWpNyEotcK0T79EBdtwF7+nheyAO/E=";
   };
 
-  vendorHash = "sha256-C6Trg2DURrHE+cYF7BewVWONOh3soEKkbnN4JjYbC48=";
+  vendorHash = "sha256-6Lklyt3A9KEMgxcCgpZEplO0XxrtEFvCzye71EfIeGc=";
 
   ldflags = [
     "-s"
