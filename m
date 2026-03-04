From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux-doc: fix build for linux >= 6.19
Date: Wed, 04 Mar 2026 16:16:52 +0000
Message-ID: <496603.patch.de36e97570c9@nixpkgs.nixlore.dev>
In-Reply-To: <496603@nixpkgs.nixlore.dev>
References: <496603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496603/commits/de36e97570c9e83d83f032edc005b7a5bd304b8b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e06ca9f7e3fdf215eae66ebc6e0cc1bfc629a2c7)
---
 pkgs/os-specific/linux/kernel/htmldocs.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/htmldocs.nix b/pkgs/os-specific/linux/kernel/htmldocs.nix
index bfd7de475e17..af43f3162783 100644
--- a/pkgs/os-specific/linux/kernel/htmldocs.nix
+++ b/pkgs/os-specific/linux/kernel/htmldocs.nix
@@ -19,6 +19,7 @@ stdenv.mkDerivation {
     patchShebangs \
       Documentation/sphinx/parse-headers.pl \
       scripts/{get_abi.pl,get_feat.pl,kernel-doc,sphinx-pre-install} \
+      tools/docs/sphinx-pre-install \
       tools/net/ynl/pyynl/ynl_gen_rst.py
   '';
 
