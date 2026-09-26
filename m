From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1-hdr: 4.1.0 -> 4.2.0
Date: Sat, 26 Sep 2026 19:35:05 +0000
Message-ID: <567226.patch.9b5f9c4f23f6@nixpkgs.nixlore.dev>
In-Reply-To: <567226@nixpkgs.nixlore.dev>
References: <567226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567226/commits/9b5f9c4f23f62c1fdb44a3ca30fc3f3ec579079e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index 0357e71cd080..0751541d1b90 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1-hdr";
-  version = "4.1.0";
+  version = "4.2.0";
 
   src = fetchFromGitHub {
     owner = "juliobbv-p";
     repo = "svt-av1-hdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-n66RPDTfBsPCR/4y8dpU3Au1WZHpkpln899e2+LKxto=";
+    hash = "sha256-axJ4C2gSQMdiGo6qLNxaQ5AWUuZp6gRnEI8Bx0B7tlw=";
   };
 
   strictDeps = true;
