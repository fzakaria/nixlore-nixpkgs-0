From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stardust-xr-non-spatial-input: 0.51.1 -> 0.52.0
Date: Mon, 05 Oct 2026 00:37:19 +0000
Message-ID: <570329.patch.4340f6fa361e@nixpkgs.nixlore.dev>
In-Reply-To: <570329@nixpkgs.nixlore.dev>
References: <570329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570329/commits/4340f6fa361ee230c5435ebd238c5edbcfb6f58d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index dd5f43beeba9..d8795eb43e97 100644
--- a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
+++ b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
@@ -19,16 +19,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stardust-xr-non-spatial-input";
-  version = "0.51.1";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "stardustxr";
     repo = "non-spatial-input";
     tag = finalAttrs.version;
-    hash = "sha256-CWPEu+WvTtCo2zUXzyQkFcb5bFG9yVu/OnjPuoGKDGA=";
+    hash = "sha256-VOaZzz3XIpyOSzBqI5+TUe1vJtKxGXUFomU7wTyBxnE=";
   };
 
-  cargoHash = "sha256-QZaVDMeuxqHy9iQngb/wpv/P+KxevkoQqGojYIVzo2s=";
+  cargoHash = "sha256-jXtFBKli3R8IA+nyQIsik/V+WcevV+ReB/6X6XeuETg=";
 
   __structuredAttrs = true;
   strictDeps = true;
