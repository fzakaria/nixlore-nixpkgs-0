From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zotero-translation-server: fix invalid unstable version scheme
Date: Sat, 29 Aug 2026 18:29:39 +0000
Message-ID: <557777.patch.5d7f5f315c91@nixpkgs.nixlore.dev>
In-Reply-To: <557777@nixpkgs.nixlore.dev>
References: <557777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557777/commits/5d7f5f315c91630ba49bd8d50bddae8ad4315d60
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/by-name/zo/zotero-translation-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/zo/zotero-translation-server/package.nix b/pkgs/by-name/zo/zotero-translation-server/package.nix
index b155736e0d6a..b85c5ab9be9d 100644
--- a/pkgs/by-name/zo/zotero-translation-server/package.nix
+++ b/pkgs/by-name/zo/zotero-translation-server/package.nix
@@ -7,7 +7,7 @@
 
 buildNpmPackage {
   pname = "zotero-translation-server";
-  version = "unstable-2023-07-13";
+  version = "2.0.5-unstable-2023-07-13";
 
   src = fetchFromGitHub {
     owner = "zotero";
