From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fx: add donationPage
Date: Thu, 03 Dec 2026 17:49:48 +0000
Message-ID: <597143.patch.9bfd8d7dc605@nixpkgs.nixlore.dev>
In-Reply-To: <597143@nixpkgs.nixlore.dev>
References: <597143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597143/commits/9bfd8d7dc605acf6e5e5e6711679614f6cd0a72c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 5675c3df6412d288fbe18a05044adf43eb8d7b34)
---
 pkgs/by-name/fx/fx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fx/fx/package.nix b/pkgs/by-name/fx/fx/package.nix
index d7f826eb8056..07e46be5fafe 100644
--- a/pkgs/by-name/fx/fx/package.nix
+++ b/pkgs/by-name/fx/fx/package.nix
@@ -43,6 +43,7 @@ buildGoModule (finalAttrs: {
   meta = {
     changelog = "https://github.com/antonmedv/fx/releases/tag/${finalAttrs.src.tag}";
     description = "Terminal JSON viewer";
+    donationPage = "https://github.com/sponsors/antonmedv";
     homepage = "https://github.com/antonmedv/fx";
     license = lib.licenses.mit;
     mainProgram = "fx";
