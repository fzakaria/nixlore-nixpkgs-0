From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svt-av1-hdr: 4.2.0 -> 4.3.1
Date: Mon, 23 Nov 2026 09:38:52 +0000
Message-ID: <592042.patch.6f8ed0ec2f68@nixpkgs.nixlore.dev>
In-Reply-To: <592042@nixpkgs.nixlore.dev>
References: <592042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592042/commits/6f8ed0ec2f68f0bb5ef9aa9ac257a953e165113f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sv/svt-av1-hdr/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sv/svt-av1-hdr/package.nix b/pkgs/by-name/sv/svt-av1-hdr/package.nix
index 0751541d1b90..3dddfdac0762 100644
--- a/pkgs/by-name/sv/svt-av1-hdr/package.nix
+++ b/pkgs/by-name/sv/svt-av1-hdr/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "svt-av1-hdr";
-  version = "4.2.0";
+  version = "4.3.1";
 
   src = fetchFromGitHub {
     owner = "juliobbv-p";
     repo = "svt-av1-hdr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-axJ4C2gSQMdiGo6qLNxaQ5AWUuZp6gRnEI8Bx0B7tlw=";
+    hash = "sha256-GmTXVO6otyhUtpvlwwWn4eWWwcvS7ba86vn+AN0qovk=";
   };
 
   strictDeps = true;
