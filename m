From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budgie-backgrounds: 4.1 -> 4.2
Date: Mon, 26 Oct 2026 15:17:17 +0000
Message-ID: <579268.patch.2da58533010f@nixpkgs.nixlore.dev>
In-Reply-To: <579268@nixpkgs.nixlore.dev>
References: <579268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579268/commits/2da58533010f58c779cb67d085e104b80c61d4c7
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BuddiesOfBudgie/budgie-backgrounds/compare/v4.1...v4.2
---
 pkgs/by-name/bu/budgie-backgrounds/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/budgie-backgrounds/package.nix b/pkgs/by-name/bu/budgie-backgrounds/package.nix
index fc40c472d55e..90761b8a7875 100644
--- a/pkgs/by-name/bu/budgie-backgrounds/package.nix
+++ b/pkgs/by-name/bu/budgie-backgrounds/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "budgie-backgrounds";
-  version = "4.1";
+  version = "4.2";
 
   src = fetchFromGitHub {
     owner = "BuddiesOfBudgie";
     repo = "budgie-backgrounds";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-veUGYYUIHfz8MTaVNWaOkWl2byWEQhTSp9iikSPcHsw=";
+    hash = "sha256-N863AFSivUbmEs3JCEIW49QF5IqTBMT1Oyd73qaDelQ=";
   };
 
   nativeBuildInputs = [
