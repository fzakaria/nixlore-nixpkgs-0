From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gtk2: mark for removal with dedicated problem
Date: Wed, 02 Dec 2026 14:37:53 +0000
Message-ID: <596644.patch.17970de5a671@nixpkgs.nixlore.dev>
In-Reply-To: <596644@nixpkgs.nixlore.dev>
References: <596644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596644/commits/17970de5a6717a6fcd05ee119f65de622e316e9f
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtk2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 8ed381529e66..ce67401b056f 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
       "gdk-x11-2.0"
       "gtk+-x11-2.0"
     ];
-    problems.broken = {
+    problems.removalTreewide = {
       message = ''
         gtk2 will be removed because because its final release 2.24.33 happened in December 2020.
         Packages using it should be migrated to gtk3 or gtk4 before NixOS 27.05.
