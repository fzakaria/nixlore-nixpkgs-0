From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] skyemu: 3-unstable-2025-02-23 -> 4
Date: Mon, 20 Oct 2025 20:06:12 +0000
Message-ID: <453980.patch.47694b03b815@nixpkgs.nixlore.dev>
In-Reply-To: <453980@nixpkgs.nixlore.dev>
References: <453980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453980/commits/47694b03b815e6fba841be2153f37ad1abd0a363
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skyemu/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index 697daa6cb5c7..02c63ae1399d 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -21,13 +21,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "skyemu";
-  version = "3-unstable-2025-02-23";
+  version = "4";
 
   src = fetchFromGitHub {
     owner = "skylersaleh";
     repo = "SkyEmu";
-    rev = "f8573db83d15791b0cd94c29ceb46bf683963ff0";
-    hash = "sha256-LI4zBKjB48zYYYVZePzefRFrw/zvg17jzh5ZOPHAWok=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rfXHOff+PG5iA19iwEij4c5aFD9XrSF1GQhIBhWzKgg=";
   };
 
   nativeBuildInputs = [
