From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _9router: 0.5.116 -> 0.5.119
Date: Sun, 22 Nov 2026 02:52:46 +0000
Message-ID: <591567.patch.7066cbfba69e@nixpkgs.nixlore.dev>
In-Reply-To: <591567@nixpkgs.nixlore.dev>
References: <591567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591567/commits/7066cbfba69e0ef16a1aaa46eeea0b6809606cae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 038d69dd1f28..7742f75a2397 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -9,11 +9,11 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "9router";
-  version = "0.5.116";
+  version = "0.5.119";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
-    hash = "sha256-xASuRKTRl9NwVtHIkGEsPBve0YA1uUL4rDADaptmqc8=";
+    hash = "sha256-V/nnrQhf+2Dd453b0yFBksSbnf0Q3A+mqAzrSZ8h2UE=";
   };
 
   npmDepsHash = "sha256-R3RFTB7Trm75fbVsCtFo+wb/jRTrIG4ZC5kKDQdQHKo=";
