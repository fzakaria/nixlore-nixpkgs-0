From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libiec61850: 1.6.2 -> 1.6.2.1
Date: Sat, 03 Oct 2026 07:02:56 +0000
Message-ID: <569688.patch.07c77283cc13@nixpkgs.nixlore.dev>
In-Reply-To: <569688@nixpkgs.nixlore.dev>
References: <569688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569688/commits/07c77283cc132226d6be152b612315e0cb8e3518
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libiec61850/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libiec61850/package.nix b/pkgs/by-name/li/libiec61850/package.nix
index b36482aa91de..b432893954df 100644
--- a/pkgs/by-name/li/libiec61850/package.nix
+++ b/pkgs/by-name/li/libiec61850/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libiec61850";
-  version = "1.6.2";
+  version = "1.6.2.1";
 
   src = fetchFromGitHub {
     owner = "mz-automation";
     repo = "libiec61850";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-KqgQxy/4vwFDkr9tVCVWDmbNuGivN6knf7rNHS+DTxc=";
+    hash = "sha256-jahJ08qOfw3V57gxRSK5fX5MszgKXQVjtDvBPGf776E=";
   };
 
   separateDebugInfo = true;
