From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmdbxx: 1.0.0 -> 1.0.2
Date: Tue, 22 Sep 2026 00:45:43 +0000
Message-ID: <565683.patch.0c2de6c49931@nixpkgs.nixlore.dev>
In-Reply-To: <565683@nixpkgs.nixlore.dev>
References: <565683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565683/commits/0c2de6c499318b47a168c895710e3e9d296c52de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmdbxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmdbxx/package.nix b/pkgs/by-name/lm/lmdbxx/package.nix
index f36619273025..99e6e7529275 100644
--- a/pkgs/by-name/lm/lmdbxx/package.nix
+++ b/pkgs/by-name/lm/lmdbxx/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lmdbxx";
-  version = "1.0.0";
+  version = "1.0.2";
 
   src = fetchFromGitHub {
     owner = "hoytech";
     repo = "lmdbxx";
     rev = finalAttrs.version;
-    sha256 = "sha256-7CxQZdgHVvmof6wVR9Mzic6tg89XJT3Z1ICGRs7PZYo=";
+    sha256 = "sha256-0c8Xev9Ys6beMQ9VD4S2o6N9R/w2eEz8iCxUiX7mW4E=";
   };
 
   buildInputs = [ lmdb ];
