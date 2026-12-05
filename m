From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clojure: 1.12.7.1681 -> 1.12.8.1686
Date: Sat, 05 Dec 2026 00:28:55 +0000
Message-ID: <597732.patch.4dda97f49cda@nixpkgs.nixlore.dev>
In-Reply-To: <597732@nixpkgs.nixlore.dev>
References: <597732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597732/commits/4dda97f49cdab2ceb6be82ad7030dfa7bb516ff8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clojure/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clojure/package.nix b/pkgs/by-name/cl/clojure/package.nix
index 54ba60ffdbfe..77e58632aced 100644
--- a/pkgs/by-name/cl/clojure/package.nix
+++ b/pkgs/by-name/cl/clojure/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "clojure";
-  version = "1.12.7.1681";
+  version = "1.12.8.1686";
 
   src = fetchurl {
     # https://github.com/clojure/brew-install/releases
     url = "https://github.com/clojure/brew-install/releases/download/${finalAttrs.version}/clojure-tools-${finalAttrs.version}.tar.gz";
-    hash = "sha256-eRwStfWgmGrnRWzFD423cVmS7MMwJzMFhGA07Rus1to=";
+    hash = "sha256-BhVHbJ5PNiEhaWU7cCOpqXAxM8MsmNOGsYe/sMj40Fk=";
   };
 
   nativeBuildInputs = [
