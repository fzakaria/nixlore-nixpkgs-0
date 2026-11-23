From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootvine: 0.1.4 -> 0.1.5
Date: Mon, 23 Nov 2026 17:28:15 +0000
Message-ID: <592199.patch.2442fae4d167@nixpkgs.nixlore.dev>
In-Reply-To: <592199@nixpkgs.nixlore.dev>
References: <592199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592199/commits/2442fae4d167a755b57263e35cc7a314e8b0cca7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootvine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index 096f58c60655..4dd155f425e2 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootvine";
-  version = "0.1.4";
+  version = "0.1.5";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-47+MgKwFUErTiop+xab4F4AY0HqOZHCZy/OSoUo5Eqs=";
+    hash = "sha256-YZhRJqsSuwA/Xh5RSELzVh1j7q9d+gwCc4iQs6cd4J0=";
   };
 
-  cargoHash = "sha256-yUq+gUSFaDNlkEv8nEpKYFYMTSelunTEfQHnvFt1osY=";
+  cargoHash = "sha256-wa9ceOMdKXgXQMmkoQYDvpwQieE9Z3LSm9X06HlwrVo=";
 
   cargoBuildFlags = [
     "--bin"
