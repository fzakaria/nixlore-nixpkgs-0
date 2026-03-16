From: "DuskyElf" <91879372+DuskyElf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] worktrunk: add DuskyElf to maintainers
Date: Mon, 16 Mar 2026 17:03:57 +0000
Message-ID: <500455.patch.98d857f34431@nixpkgs.nixlore.dev>
In-Reply-To: <500455@nixpkgs.nixlore.dev>
References: <500455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500455/commits/98d857f34431c4a22fb3a21ad2d5bda1cf2258d5
X-GitHub-Login: DuskyElf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/worktrunk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wo/worktrunk/package.nix b/pkgs/by-name/wo/worktrunk/package.nix
index e822b1e88c7e..8e637729861f 100644
--- a/pkgs/by-name/wo/worktrunk/package.nix
+++ b/pkgs/by-name/wo/worktrunk/package.nix
@@ -74,6 +74,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     platforms = lib.platforms.unix;
     mainProgram = "wt";
-    maintainers = with lib.maintainers; [ siriobalmelli ];
+    maintainers = with lib.maintainers; [
+      siriobalmelli
+      DuskyElf
+    ];
   };
 })
