From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] smartmontools: add samasaur to maintainers
Date: Thu, 08 Jan 2026 20:57:26 +0000
Message-ID: <478194.patch.c85a3f220582@nixpkgs.nixlore.dev>
In-Reply-To: <478194@nixpkgs.nixlore.dev>
References: <478194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478194/commits/c85a3f22058208d82acf659da136d799c6db6faa
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smartmontools/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sm/smartmontools/package.nix b/pkgs/by-name/sm/smartmontools/package.nix
index 40f81b5413db..4d3df0776b9a 100644
--- a/pkgs/by-name/sm/smartmontools/package.nix
+++ b/pkgs/by-name/sm/smartmontools/package.nix
@@ -90,7 +90,10 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tools for monitoring the health of hard drives";
     homepage = "https://www.smartmontools.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ Frostman ];
+    maintainers = with lib.maintainers; [
+      Frostman
+      samasaur
+    ];
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "smartctl";
   };
