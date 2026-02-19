From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ettercap: add makefu as maintainer
Date: Thu, 19 Feb 2026 08:01:10 +0000
Message-ID: <492005.patch.acec79db3b3c@nixpkgs.nixlore.dev>
In-Reply-To: <492005@nixpkgs.nixlore.dev>
References: <492005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492005/commits/acec79db3b3cf7dcff02e41d38cbed4d9cc903f8
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/ettercap/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/et/ettercap/package.nix b/pkgs/by-name/et/ettercap/package.nix
index 6a713122c35e..d7d001ba6b33 100644
--- a/pkgs/by-name/et/ettercap/package.nix
+++ b/pkgs/by-name/et/ettercap/package.nix
@@ -86,6 +86,9 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Ettercap/ettercap/releases/tag/${finalAttrs.version}";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ pSub ];
+    maintainers = with lib.maintainers; [
+      pSub
+      makefu
+    ];
   };
 })
