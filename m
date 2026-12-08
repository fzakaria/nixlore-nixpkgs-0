From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fabric-ai: 1.4.585 -> 1.4.595
Date: Tue, 08 Dec 2026 10:20:16 +0000
Message-ID: <599157.patch.dbedac5fa69b@nixpkgs.nixlore.dev>
In-Reply-To: <599157@nixpkgs.nixlore.dev>
References: <599157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599157/commits/dbedac5fa69be9d545678314a2e823541cbe0e93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fa/fabric-ai/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/fabric-ai/package.nix b/pkgs/by-name/fa/fabric-ai/package.nix
index 7a3219862052..a8b1b34714e7 100644
--- a/pkgs/by-name/fa/fabric-ai/package.nix
+++ b/pkgs/by-name/fa/fabric-ai/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "fabric-ai";
-  version = "1.4.585";
+  version = "1.4.595";
 
   src = fetchFromGitHub {
     owner = "danielmiessler";
     repo = "fabric";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3fsod8rgkPoaM1HHis0U5VYoMpruW9tyGS6xG/WEq+4=";
+    hash = "sha256-2JoDdFcWoSRZoTxPl6C0M5QKPwcF4ksZfyo+Skgbbfw=";
   };
 
   vendorHash = "sha256-xOX7fpvJxVvcfgWYRhA93FyXhT2lSsPLB+/MryMqv00=";
