From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] stardust-xr-non-spatial-input: 0.51.1 -> 0.52.0
Date: Wed, 21 Oct 2026 20:51:50 +0000
Message-ID: <577010.patch.79cb01a40fbd@nixpkgs.nixlore.dev>
In-Reply-To: <577010@nixpkgs.nixlore.dev>
References: <577010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577010/commits/79cb01a40fbd50c7f371df414a756635c8731219
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix b/pkgs/by-name/st/stardust-xr-non-spatial-input/package.nix
index 57e9ba4b5409..1473d6678df5 100644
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
   nativeBuildInputs = [
