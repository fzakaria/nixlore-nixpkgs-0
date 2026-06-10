From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] dconf: add `man` output
Date: Wed, 10 Jun 2026 23:16:26 +0000
Message-ID: <530541.patch.7edc8b40063a@nixpkgs.nixlore.dev>
In-Reply-To: <530541@nixpkgs.nixlore.dev>
References: <530541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530541/commits/7edc8b40063af44802398912b0b6836d44ba3a6b
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

out: 104K -> 92K
man: 0K -> 12K
---
 pkgs/by-name/dc/dconf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/dc/dconf/package.nix b/pkgs/by-name/dc/dconf/package.nix
index 73dd2a3fee42..dcef677247bd 100644
--- a/pkgs/by-name/dc/dconf/package.nix
+++ b/pkgs/by-name/dc/dconf/package.nix
@@ -33,6 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     "out"
     "lib"
     "dev"
+    "man"
   ]
   ++ lib.optional withDocs "devdoc";
 
