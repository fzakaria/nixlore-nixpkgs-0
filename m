From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaynotificationcenter: 0.12.6 -> 0.12.7
Date: Tue, 08 Dec 2026 16:21:20 +0000
Message-ID: <599474.patch.0818eea2b7cd@nixpkgs.nixlore.dev>
In-Reply-To: <599474@nixpkgs.nixlore.dev>
References: <599474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599474/commits/0818eea2b7cdb6f208504e3e11336dcd0aaa14ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swaynotificationcenter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swaynotificationcenter/package.nix b/pkgs/by-name/sw/swaynotificationcenter/package.nix
index b555ec78c04e..93389c333a6a 100644
--- a/pkgs/by-name/sw/swaynotificationcenter/package.nix
+++ b/pkgs/by-name/sw/swaynotificationcenter/package.nix
@@ -36,13 +36,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SwayNotificationCenter";
-  version = "0.12.6";
+  version = "0.12.7";
 
   src = fetchFromGitHub {
     owner = "ErikReider";
     repo = "SwayNotificationCenter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-U5jsH2hSMTNMCtmo+lIXunam4M+B3xxMQU1SM3ZK5X0=";
+    hash = "sha256-7o5G8g1hCNUtfhF7XVA3IhTb9SJG8ROqRICNBlz9Jw4=";
   };
 
   # build pkg-config is required to locate the native `scdoc` input
