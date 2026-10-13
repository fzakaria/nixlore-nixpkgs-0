From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wideriver: 1.3.1 -> 1.4.0
Date: Tue, 13 Oct 2026 06:05:37 +0000
Message-ID: <573497.patch.0c4154c973ab@nixpkgs.nixlore.dev>
In-Reply-To: <573497@nixpkgs.nixlore.dev>
References: <573497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573497/commits/0c4154c973ab9eeef619c2767aa226dc60c47c79
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wideriver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
index 078d50ca9e3e..b488efe717b7 100644
--- a/pkgs/by-name/wi/wideriver/package.nix
+++ b/pkgs/by-name/wi/wideriver/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "wideriver";
-  version = "1.3.1";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "alex-courtis";
     repo = "wideriver";
     tag = finalAttrs.version;
-    hash = "sha256-HdmgTRIR5+mK3almk7kUZdSdJl9tHCDztlEqZ6MLVNI=";
+    hash = "sha256-GFAg0XSZLp0xnxDhSzph/tfKUYItW3y4H1J7YUEAEcU=";
   };
 
   nativeBuildInputs = [
