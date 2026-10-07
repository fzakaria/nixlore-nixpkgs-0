From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmdbxx: 1.0.2 -> 1.0.3
Date: Wed, 07 Oct 2026 02:19:54 +0000
Message-ID: <571153.patch.5c7c45e54368@nixpkgs.nixlore.dev>
In-Reply-To: <571153@nixpkgs.nixlore.dev>
References: <571153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571153/commits/5c7c45e5436844781f3932f4765c2fb079f807ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lm/lmdbxx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lm/lmdbxx/package.nix b/pkgs/by-name/lm/lmdbxx/package.nix
index 99e6e7529275..f5a0e19ccf8a 100644
--- a/pkgs/by-name/lm/lmdbxx/package.nix
+++ b/pkgs/by-name/lm/lmdbxx/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lmdbxx";
-  version = "1.0.2";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "hoytech";
     repo = "lmdbxx";
     rev = finalAttrs.version;
-    sha256 = "sha256-0c8Xev9Ys6beMQ9VD4S2o6N9R/w2eEz8iCxUiX7mW4E=";
+    sha256 = "sha256-//9dzddb0unW9fEy7POZZ/6SspHMzkZ/x5r/w10xu0o=";
   };
 
   buildInputs = [ lmdb ];
