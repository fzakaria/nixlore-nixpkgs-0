From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oathkeeper: add debtquity to maintainers
Date: Sun, 01 Mar 2026 02:46:50 +0000
Message-ID: <495402.patch.2a5756513fe2@nixpkgs.nixlore.dev>
In-Reply-To: <495402@nixpkgs.nixlore.dev>
References: <495402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495402/commits/2a5756513fe28f777c24e0916df9de0922ff3a95
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* add self as maintainer for oathkeeper
---
 pkgs/by-name/oa/oathkeeper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/oa/oathkeeper/package.nix b/pkgs/by-name/oa/oathkeeper/package.nix
index 9e586a9fe021..2cba65f26625 100644
--- a/pkgs/by-name/oa/oathkeeper/package.nix
+++ b/pkgs/by-name/oa/oathkeeper/package.nix
@@ -40,7 +40,10 @@ buildGoModule {
     description = "Open-source identity and access proxy that authorizes HTTP requests based on sets of rules";
     homepage = "https://www.ory.sh/oathkeeper/";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ camcalaquian ];
+    maintainers = with lib.maintainers; [
+      camcalaquian
+      debtquity
+    ];
     mainProgram = "oathkeeper";
   };
 }
