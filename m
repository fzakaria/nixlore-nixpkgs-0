From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bugdom: add iedame to maintainers
Date: Mon, 30 Nov 2026 21:52:28 +0000
Message-ID: <595810.patch.424b3e04a7d2@nixpkgs.nixlore.dev>
In-Reply-To: <595810@nixpkgs.nixlore.dev>
References: <595810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595810/commits/424b3e04a7d2be725394195c94f00b010a918da9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/bu/bugdom/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/bu/bugdom/package.nix b/pkgs/by-name/bu/bugdom/package.nix
index af6ce9552996..20f0328b9544 100644
--- a/pkgs/by-name/bu/bugdom/package.nix
+++ b/pkgs/by-name/bu/bugdom/package.nix
@@ -82,7 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Port of Bugdom, a 1999 Macintosh game by Pangea Software, for modern operating systems";
     homepage = "https://github.com/jorio/Bugdom";
     license = lib.licenses.cc-by-sa-40;
-    maintainers = with lib.maintainers; [ lux ];
+    maintainers = with lib.maintainers; [
+      iedame
+      lux
+    ];
     mainProgram = "Bugdom";
     platforms = lib.platforms.unix;
   };
