From: "Gaute Magnussen" <gaute.magnussen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pgbackrest: add gautema to maintainers
Date: Mon, 23 Nov 2026 10:42:47 +0000
Message-ID: <592067.patch.f2408e0c69cd@nixpkgs.nixlore.dev>
In-Reply-To: <592067@nixpkgs.nixlore.dev>
References: <592067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592067/commits/f2408e0c69cdaff2ff5fdf37e52f18b9262c848c
X-GitHub-Login: gautema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/pg/pgbackrest/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index e36b26b43d58..ef334395d2d3 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -58,6 +58,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/pgbackrest/pgbackrest/releases/tag/release%2F${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "pgbackrest";
-    maintainers = with lib.maintainers; [ zaninime ];
+    maintainers = with lib.maintainers; [
+      gautema
+      zaninime
+    ];
   };
 })
