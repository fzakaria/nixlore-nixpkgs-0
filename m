From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] forgejo: 12.0.0 -> 12.0.1
Date: Thu, 31 Jul 2025 12:06:41 +0000
Message-ID: <429827.patch.216496c7b14e@nixpkgs.nixlore.dev>
In-Reply-To: <429827@nixpkgs.nixlore.dev>
References: <429827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429827/commits/216496c7b14e0f09d933cebdf301f4693c577f1a
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://codeberg.org/forgejo/forgejo/src/branch/forgejo/release-notes-published/12.0.1.md
https://codeberg.org/forgejo/forgejo/releases/tag/v12.0.1
(cherry picked from commit d818d9706cc0d5be0ac34ee02bdac1d0eb05eeb8)
---
 pkgs/by-name/fo/forgejo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fo/forgejo/package.nix b/pkgs/by-name/fo/forgejo/package.nix
index bc5b3fae0797..0f52612f16b4 100644
--- a/pkgs/by-name/fo/forgejo/package.nix
+++ b/pkgs/by-name/fo/forgejo/package.nix
@@ -1,6 +1,6 @@
 import ./generic.nix {
-  version = "12.0.0";
-  hash = "sha256-8cokjK9fbxd9lm+5oDoMll9f7ejiVzMNuDgC0Pk1pbM=";
+  version = "12.0.1";
+  hash = "sha256-MBk5QHjnyMXmQDIbMuehjcGN/PUN1ViRtIi1pJGHlW0=";
   npmDepsHash = "sha256-kq2AV1D0xA4Csm8XUTU5D0iCmyuajcnwlLdPjJ/mj1g=";
   vendorHash = "sha256-B9menPCDUOYHPCS0B5KpxuE03FdFXmA8XqkiYEAxs5Y=";
   lts = false;
