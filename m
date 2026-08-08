From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] super: fix license
Date: Sat, 08 Aug 2026 23:54:16 +0000
Message-ID: <550645.patch.684c8ec14429@nixpkgs.nixlore.dev>
In-Reply-To: <550645@nixpkgs.nixlore.dev>
References: <550645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550645/commits/684c8ec144298c788d160f32b07f102d85d6916d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1ac89ed4e8015d2141da72587ac2f4a2f7b282ee)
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
