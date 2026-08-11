From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add dibenzepin to squawk
Date: Tue, 11 Aug 2026 22:45:39 +0000
Message-ID: <551657.patch.02eb1d46177e@nixpkgs.nixlore.dev>
In-Reply-To: <551657@nixpkgs.nixlore.dev>
References: <551657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551657/commits/02eb1d46177e43f53f4bfd11342b899ffe1cc8d5
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/squawk/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/squawk/package.nix b/pkgs/by-name/sq/squawk/package.nix
index c07e786f30a4..01caac06e766 100644
--- a/pkgs/by-name/sq/squawk/package.nix
+++ b/pkgs/by-name/sq/squawk/package.nix
@@ -51,6 +51,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://squawkhq.com";
     changelog = "https://github.com/sbdchd/squawk/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Only;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.dibenzepin ];
   };
 })
