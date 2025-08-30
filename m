From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vigra: add kyehn as maintainer
Date: Sat, 30 Aug 2025 10:57:18 +0000
Message-ID: <438583.patch.eb60a3b59a89@nixpkgs.nixlore.dev>
In-Reply-To: <438583@nixpkgs.nixlore.dev>
References: <438583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438583/commits/eb60a3b59a8926b4d70580cb93756c85f588b3c2
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/vigra/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index a0d7b89a2e5e..46d4965c105f 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -77,7 +77,10 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "vigra-config";
     homepage = "https://hci.iwr.uni-heidelberg.de/vigra";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ShamrockLee ];
+    maintainers = with lib.maintainers; [
+      ShamrockLee
+      kyehn
+    ];
     platforms = lib.platforms.unix;
   };
 })
