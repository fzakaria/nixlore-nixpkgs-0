From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bootvine: 0.1.5 -> 0.2.0
Date: Thu, 03 Dec 2026 18:17:19 +0000
Message-ID: <597157.patch.490dce99653e@nixpkgs.nixlore.dev>
In-Reply-To: <597157@nixpkgs.nixlore.dev>
References: <597157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597157/commits/490dce99653ece40ccdef471aed6ccba650522d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bootvine/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bo/bootvine/package.nix b/pkgs/by-name/bo/bootvine/package.nix
index 4dd155f425e2..ee88a0e58c70 100644
--- a/pkgs/by-name/bo/bootvine/package.nix
+++ b/pkgs/by-name/bo/bootvine/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bootvine";
-  version = "0.1.5";
+  version = "0.2.0";
   __structuredAttrs = true;
 
   src = fetchFromGitea {
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "wvhulle";
     repo = "bootvine";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YZhRJqsSuwA/Xh5RSELzVh1j7q9d+gwCc4iQs6cd4J0=";
+    hash = "sha256-pG3ZNAY7Ykp6zJqF9mZpTuLOSLmOqwjK5u0nFeFs4H8=";
   };
 
-  cargoHash = "sha256-wa9ceOMdKXgXQMmkoQYDvpwQieE9Z3LSm9X06HlwrVo=";
+  cargoHash = "sha256-hGzxktjQLz/Fa7QayDXIcJdXNBqgkKb6ezPnd3jyRys=";
 
   cargoBuildFlags = [
     "--bin"
