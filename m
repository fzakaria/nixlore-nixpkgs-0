From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mew: 1.0-unstable-2025-06-20 -> 1.0-unstable-2026-03-18
Date: Mon, 04 May 2026 11:12:36 +0000
Message-ID: <516460.patch.eb2bbe487946@nixpkgs.nixlore.dev>
In-Reply-To: <516460@nixpkgs.nixlore.dev>
References: <516460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516460/commits/eb2bbe487946ea721717b713ed2446fb9e534ae2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mew/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
index ff3911fde990..256eb081c148 100644
--- a/pkgs/by-name/me/mew/package.nix
+++ b/pkgs/by-name/me/mew/package.nix
@@ -16,13 +16,13 @@
 }:
 stdenv.mkDerivation {
   pname = "mew";
-  version = "1.0-unstable-2025-06-20";
+  version = "1.0-unstable-2026-03-18";
 
   src = fetchFromCodeberg {
     owner = "sewn";
     repo = "mew";
-    rev = "af6440da8fe6683cf0b873e0a98c293bf02c3447";
-    hash = "sha256-NbpYITHO81fnaDY0dtolaUBdRqQNKwHQz/lBQMOHM5c=";
+    rev = "98dea211e634ccc2f75b4dae09fc2705666c6322";
+    hash = "sha256-u0TBWPBOdXNYwuwn9U1xqJsUShyOz9MIP1CNozcxbzg=";
   };
 
   nativeBuildInputs = [
