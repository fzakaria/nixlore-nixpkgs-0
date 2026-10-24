From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convoyeur: 0.1.1 -> 0.1.2
Date: Sat, 24 Oct 2026 00:54:10 +0000
Message-ID: <578108.patch.094b34d82d79@nixpkgs.nixlore.dev>
In-Reply-To: <578108@nixpkgs.nixlore.dev>
References: <578108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578108/commits/094b34d82d79206e0240a3f4be5759f282aac67a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convoyeur/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/convoyeur/package.nix b/pkgs/by-name/co/convoyeur/package.nix
index f9406551c0f5..364441399ee9 100644
--- a/pkgs/by-name/co/convoyeur/package.nix
+++ b/pkgs/by-name/co/convoyeur/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "convoyeur";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromCodeberg {
     owner = "classabbyamp";
     repo = "convoyeur";
     tag = "v${version}";
-    hash = "sha256-gfOmi3yyGEjGPooWocCBIO5wR5hKgz4HmbJBiIMh4RE=";
+    hash = "sha256-l4QAZJX9ht10cwqk/yckmrfdu46vYQlOeT1UtsT+SRY=";
   };
 
-  cargoHash = "sha256-rMRKTaKleO5QNeLM0jAOJ2kCKGfJxQWACWTqU8A8wt8=";
+  cargoHash = "sha256-KvPwyyEK3qI77KDhrqMwcFH4Vq0PF5pRMkFsZggtWS4=";
 
   passthru.updateScript = nix-update-script { };
 
