From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] gargoyle: add iedame to maintainers
Date: Wed, 25 Nov 2026 10:07:37 +0000
Message-ID: <592968.patch.79ce24da7433@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/79ce24da743399d50bd6713323d9e3cb589bb60d
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
(cherry picked from commit a8be19e2eb4f8f46618312a3c14dc0b9eb277267)
---
 pkgs/by-name/ga/gargoyle/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/gargoyle/package.nix b/pkgs/by-name/ga/gargoyle/package.nix
index 4d21d65e2702..0756e09357ee 100644
--- a/pkgs/by-name/ga/gargoyle/package.nix
+++ b/pkgs/by-name/ga/gargoyle/package.nix
@@ -82,6 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Interactive fiction interpreter GUI";
     mainProgram = "gargoyle";
     platforms = lib.platforms.unix;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
