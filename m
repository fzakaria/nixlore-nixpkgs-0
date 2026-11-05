From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mdbook-d2: 0.3.9 -> 0.3.10
Date: Thu, 05 Nov 2026 14:12:26 +0000
Message-ID: <583629.patch.7c14a0692f3f@nixpkgs.nixlore.dev>
In-Reply-To: <583629@nixpkgs.nixlore.dev>
References: <583629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583629/commits/7c14a0692f3f356e6095d4371b028ac880960c16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/md/mdbook-d2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/mdbook-d2/package.nix b/pkgs/by-name/md/mdbook-d2/package.nix
index ec81bffb1f7a..490e03f70f26 100644
--- a/pkgs/by-name/md/mdbook-d2/package.nix
+++ b/pkgs/by-name/md/mdbook-d2/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mdbook-d2";
-  version = "0.3.9";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "danieleades";
     repo = "mdbook-d2";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TGNH89LeFsBTeL92ZFesHLxFzdAweSg3j0SXwvUzqig=";
+    hash = "sha256-e7A7tvDr3Ze2+nMxCMqNkk7qbWOrqLtXA5W5pENuAv0=";
   };
 
-  cargoHash = "sha256-A+viDBoK/L5yKnEfO0Vrh223AI1KJbuQIdRatpmz1dw=";
+  cargoHash = "sha256-8T6D0TsW3bLoqPoJPzz710ERziHOd4M3yfquWiyexGI=";
   doCheck = false;
 
   meta = {
