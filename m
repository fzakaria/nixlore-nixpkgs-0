From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silo: 2026-11-09T00-00-00Z -> 2026-11-12T00-00-00Z
Date: Tue, 24 Nov 2026 08:54:30 +0000
Message-ID: <592492.patch.f937e547d467@nixpkgs.nixlore.dev>
In-Reply-To: <592492@nixpkgs.nixlore.dev>
References: <592492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592492/commits/f937e547d4670e98137792022af89ac8b14bdb7f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/silo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/silo/package.nix b/pkgs/by-name/si/silo/package.nix
index 634e1a753f99..dd70fa0822fb 100644
--- a/pkgs/by-name/si/silo/package.nix
+++ b/pkgs/by-name/si/silo/package.nix
@@ -36,16 +36,16 @@ buildGo127Module (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "silo";
-  version = "2026-11-09T00-00-00Z";
+  version = "2026-11-12T00-00-00Z";
 
   src = fetchFromGitHub {
     owner = "pgsty";
     repo = "silo";
     tag = "RELEASE.${finalAttrs.version}";
-    hash = "sha256-F5/9b/UbXPJICLs9zy7JtxeKrcfLfTvWCtbMPcyG0Kg=";
+    hash = "sha256-29Mm2gvnZEZ71Ib0hP8hMGmpn7EiWu7KnMVPj1sJP8U=";
   };
 
-  vendorHash = "sha256-JeBgWsKxnGElVtngnlf2eo7U7sQ+RMb/EjvkE+6n6v0=";
+  vendorHash = "sha256-OuyZPq8bgg7hOJOymbZX9536KAaCUvQ4N1GkqbhbkZE=";
 
   subPackages = [ "." ];
 
