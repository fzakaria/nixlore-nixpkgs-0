From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gotools: 0.52.0 -> 0.53.0
Date: Mon, 23 Nov 2026 04:30:31 +0000
Message-ID: <591961.patch.d6ed15278a4d@nixpkgs.nixlore.dev>
In-Reply-To: <591961@nixpkgs.nixlore.dev>
References: <591961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591961/commits/d6ed15278a4d597d4898196b4e7c9ba650b64c8d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gotools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gotools/package.nix b/pkgs/by-name/go/gotools/package.nix
index 9c5eda9c1132..d196cc04ac58 100644
--- a/pkgs/by-name/go/gotools/package.nix
+++ b/pkgs/by-name/go/gotools/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gotools";
-  version = "0.52.0";
+  version = "0.53.0";
 
   # using GitHub instead of https://go.googlesource.com/tools because Gitiles UI is too basic to browse
   src = fetchFromGitHub {
     owner = "golang";
     repo = "tools";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-invRApL81q9uIUCbBUhWGyS+14OKK6HZYdONzhHGKP4=";
+    hash = "sha256-Iyx5KuCqePmn2gbSEcoiTWiFQu4iT5rWvV0jnMbR9Y4=";
   };
 
-  vendorHash = "sha256-+1/eKOwN4yUvLCgGRJbW6MTleIEodfcIoEHCBRHd2MQ=";
+  vendorHash = "sha256-sxzCiyFzZJh8KXpTd+cxM+Uh2GYhSMpx3d4hkTotESU=";
 
   nativeBuildInputs = [ makeWrapper ];
 
