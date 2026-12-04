From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stevenblack-blocklist: 3.16.132 -> 3.16.135
Date: Fri, 04 Dec 2026 03:48:38 +0000
Message-ID: <597326.patch.f3c67ca3ae3e@nixpkgs.nixlore.dev>
In-Reply-To: <597326@nixpkgs.nixlore.dev>
References: <597326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597326/commits/f3c67ca3ae3ee161bef8ed472da959ff44a6f66c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stevenblack-blocklist/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/stevenblack-blocklist/package.nix b/pkgs/by-name/st/stevenblack-blocklist/package.nix
index e195368f72ef..5f45b2123361 100644
--- a/pkgs/by-name/st/stevenblack-blocklist/package.nix
+++ b/pkgs/by-name/st/stevenblack-blocklist/package.nix
@@ -6,13 +6,13 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "stevenblack-blocklist";
-  version = "3.16.132";
+  version = "3.16.135";
 
   src = fetchFromGitHub {
     owner = "StevenBlack";
     repo = "hosts";
     tag = finalAttrs.version;
-    hash = "sha256-HtkB2JWz39EIctr3I29DNWAlyXkgQl5fCsarG2EabjQ=";
+    hash = "sha256-l/0dd1xg2hvfuDTlDADTnvsrXa3W9T9NZFAUM53H2r4=";
   };
 
   outputs = [
