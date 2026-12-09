From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcelog: 213 -> 214
Date: Wed, 09 Dec 2026 13:51:44 +0000
Message-ID: <599837.patch.df450b486062@nixpkgs.nixlore.dev>
In-Reply-To: <599837@nixpkgs.nixlore.dev>
References: <599837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599837/commits/df450b486062cd2b69d1b2ad7ef3b8292fcd6b4a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcelog/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mc/mcelog/package.nix b/pkgs/by-name/mc/mcelog/package.nix
index ecc4a5b8b112..cc57a3e4659c 100644
--- a/pkgs/by-name/mc/mcelog/package.nix
+++ b/pkgs/by-name/mc/mcelog/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mcelog";
-  version = "213";
+  version = "214";
 
   src = fetchFromGitHub {
     owner = "andikleen";
     repo = "mcelog";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-T+14d/93AKZs0a5VQLrj2xdXzuzTnA5LxlFtbXTnuhY=";
+    hash = "sha256-sInMllqiW1o1RpCOWKFE9tBvVGxakVSSk7P+bIZkdmQ=";
   };
 
   postPatch = ''
