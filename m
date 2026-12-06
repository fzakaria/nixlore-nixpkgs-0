From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rspamd: 4.3.1 -> 4.3.2
Date: Sun, 06 Dec 2026 14:15:33 +0000
Message-ID: <598322.patch.c259c7dc754b@nixpkgs.nixlore.dev>
In-Reply-To: <598322@nixpkgs.nixlore.dev>
References: <598322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598322/commits/c259c7dc754b72f6fba646c1445f1573771dc911
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rspamd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rs/rspamd/package.nix b/pkgs/by-name/rs/rspamd/package.nix
index 9650d71ffe4c..64cadcf0cc91 100644
--- a/pkgs/by-name/rs/rspamd/package.nix
+++ b/pkgs/by-name/rs/rspamd/package.nix
@@ -47,13 +47,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rspamd";
-  version = "4.3.1";
+  version = "4.3.2";
 
   src = fetchFromGitHub {
     owner = "rspamd";
     repo = "rspamd";
     tag = finalAttrs.version;
-    hash = "sha256-pHAJ5PyZsru4jryYDTYSoFY7QwfK9/AV3TzfNGCzvcY=";
+    hash = "sha256-yv7QdvayR89Zy73IFv2pOLqJOYdVGcFmFRsiN1zFsgc=";
   };
 
   nativeBuildInputs = [
