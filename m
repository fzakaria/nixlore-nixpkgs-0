From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] portwave: 0.19.3 -> 0.19.4
Date: Sun, 11 Oct 2026 17:26:31 +0000
Message-ID: <572895.patch.c8bba8ac86c0@nixpkgs.nixlore.dev>
In-Reply-To: <572895@nixpkgs.nixlore.dev>
References: <572895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572895/commits/c8bba8ac86c0052c685753cb90a694e613f7c3ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/portwave/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/portwave/package.nix b/pkgs/by-name/po/portwave/package.nix
index dc97cbbd04fb..3f8e5ecf5430 100644
--- a/pkgs/by-name/po/portwave/package.nix
+++ b/pkgs/by-name/po/portwave/package.nix
@@ -10,17 +10,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "portwave";
-  version = "0.19.3";
+  version = "0.19.4";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "assassin-marcos";
     repo = "portwave";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N1/ryYMwlkwPfOZexZVFiR2Wr8w8zq6l9gKK4PLPJqU=";
+    hash = "sha256-0AAVAMqBtvuN2ElBbEVaJaIL5nfVXEcJOPnmJM9JJFk=";
   };
 
-  cargoHash = "sha256-5UOsPswU+nyH5x3JDcyPgUbhIPxRzWzWyekwZboKdlE=";
+  cargoHash = "sha256-QPaL5ifmxwpUuHgEYowrdguGtK56UYW0K0bbIf3POEY=";
 
   nativeBuildInputs = [ pkg-config ];
 
