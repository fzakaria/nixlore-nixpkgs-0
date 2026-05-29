From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super: fix license
Date: Fri, 29 May 2026 21:53:34 +0000
Message-ID: <525727.patch.1ac89ed4e801@nixpkgs.nixlore.dev>
In-Reply-To: <525727@nixpkgs.nixlore.dev>
References: <525727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525727/commits/1ac89ed4e8015d2141da72587ac2f4a2f7b282ee
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/super/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/su/super/package.nix b/pkgs/by-name/su/super/package.nix
index 295109bc241d..a2b911e44652 100644
--- a/pkgs/by-name/su/super/package.nix
+++ b/pkgs/by-name/su/super/package.nix
@@ -39,7 +39,12 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/brimdata/super/releases/tag/v${finalAttrs.version}";
     description = "Analytics database that puts JSON and relational tables on equal footing";
     homepage = "https://superdb.org";
-    license = lib.licenses.bsd3;
+    license = {
+      free = false;
+      fullName = "SuperDB Source Available License version 1.0";
+      redistributable = true;
+      url = "https://github.com/brimdata/super/blob/5baa422ab9791bfc1a7f778b2e4354885825adf8/LICENSE.md";
+    };
     mainProgram = "super";
     maintainers = with lib.maintainers; [ hythera ];
   };
