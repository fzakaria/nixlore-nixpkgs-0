From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] webeep-sync: 1.0.3-unstable-2026-03-24 -> 1.0.3
Date: Fri, 10 Apr 2026 04:36:42 +0000
Message-ID: <508522.patch.c2b8b622ce8d@nixpkgs.nixlore.dev>
In-Reply-To: <508522@nixpkgs.nixlore.dev>
References: <508522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508522/commits/c2b8b622ce8de264656af90cf256f4d8dacd7461
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/webeep-sync/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/webeep-sync/package.nix b/pkgs/by-name/we/webeep-sync/package.nix
index 911c34414df8..2a112b41cf3a 100644
--- a/pkgs/by-name/we/webeep-sync/package.nix
+++ b/pkgs/by-name/we/webeep-sync/package.nix
@@ -18,7 +18,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "webeep-sync";
-  version = "1.0.3-unstable-2026-03-24";
+  version = "1.0.3";
 
   src = fetchFromGitHub {
     owner = "toto04";
