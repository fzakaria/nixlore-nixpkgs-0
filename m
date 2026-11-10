From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _9router: 0.5.112 -> 0.5.116
Date: Tue, 10 Nov 2026 01:46:29 +0000
Message-ID: <585844.patch.723d4f2df13e@nixpkgs.nixlore.dev>
In-Reply-To: <585844@nixpkgs.nixlore.dev>
References: <585844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585844/commits/723d4f2df13ea8c9f26855b8ce4d91c58c9f5b7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/_9/_9router/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/_9/_9router/package.nix b/pkgs/by-name/_9/_9router/package.nix
index 135057e4533a..038d69dd1f28 100644
--- a/pkgs/by-name/_9/_9router/package.nix
+++ b/pkgs/by-name/_9/_9router/package.nix
@@ -9,11 +9,11 @@ buildNpmPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "9router";
-  version = "0.5.112";
+  version = "0.5.116";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/9router/-/9router-${finalAttrs.version}.tgz";
-    hash = "sha256-XEtAwfDUOVlKTRm/P+O+9smDpBzf5Lj3edXEm1DcvdE=";
+    hash = "sha256-xASuRKTRl9NwVtHIkGEsPBve0YA1uUL4rDADaptmqc8=";
   };
 
   npmDepsHash = "sha256-R3RFTB7Trm75fbVsCtFo+wb/jRTrIG4ZC5kKDQdQHKo=";
