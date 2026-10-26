From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-10-13 -> 0-unstable-2026-10-25
Date: Mon, 26 Oct 2026 11:24:07 +0000
Message-ID: <579181.patch.bd90186544f6@nixpkgs.nixlore.dev>
In-Reply-To: <579181@nixpkgs.nixlore.dev>
References: <579181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579181/commits/bd90186544f624ca03c64d07d4997f803b984174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 9185066b7fab..b2b18b5dd05a 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -12,14 +12,14 @@ let
 in
 python.pkgs.buildPythonPackage (finalAttrs: {
   pname = "searxng";
-  version = "0-unstable-2026-10-13";
+  version = "0-unstable-2026-10-25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "searxng";
     repo = "searxng";
-    rev = "22c64b8d394b680c7ea96be25f36dad14126420a";
-    hash = "sha256-QD4ZX94b7UYoUwbkBAcJeXlyvrHVWg8khrWTPluEYiY=";
+    rev = "54ca1d9cfb08674f66261d7f351b063558dfcc62";
+    hash = "sha256-Mc95iuzXuhyPZX4IPnNLjarLZ+exqE7pYOx77TdtT40=";
   };
 
   postPatch = ''
