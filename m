From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] regolith: 1.8.0 -> 1.9.0
Date: Wed, 02 Dec 2026 01:36:06 +0000
Message-ID: <596369.patch.dae80ccdb6ee@nixpkgs.nixlore.dev>
In-Reply-To: <596369@nixpkgs.nixlore.dev>
References: <596369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596369/commits/dae80ccdb6ee0502f12d15c5cf31382566940614
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/regolith/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/re/regolith/package.nix b/pkgs/by-name/re/regolith/package.nix
index f2f30b2f6e77..ceae5f99af62 100644
--- a/pkgs/by-name/re/regolith/package.nix
+++ b/pkgs/by-name/re/regolith/package.nix
@@ -7,13 +7,13 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "regolith";
-  version = "1.8.0";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "Bedrock-OSS";
     repo = "regolith";
     tag = finalAttrs.version;
-    hash = "sha256-jaUpNPRh3mZPz2z9+1mG5337NHaakP+4HOWENCzIfTY=";
+    hash = "sha256-aLuWWL8vxZfmm7QfTCh1ElET1lyrSJy14fQa9Ws+xjY=";
   };
 
   # Requires network access.
