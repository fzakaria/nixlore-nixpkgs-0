From: "nothingneko" <me@jaiden.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] Update pkgs/by-name/fl/flatbuddy/package.nix
Date: Fri, 15 May 2026 19:28:04 +0000
Message-ID: <520605.patch.b9f8564a8883@nixpkgs.nixlore.dev>
In-Reply-To: <520605@nixpkgs.nixlore.dev>
References: <520605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520605/commits/b9f8564a8883ac70f0696c5ee6d4f9ad484965c1
X-GitHub-Login: nothingneko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Nico Felbinger <26925347+felbinger@users.noreply.github.com>
---
 pkgs/by-name/fl/flatbuddy/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fl/flatbuddy/package.nix b/pkgs/by-name/fl/flatbuddy/package.nix
index a9d0fda1bf27..3869c235b14f 100644
--- a/pkgs/by-name/fl/flatbuddy/package.nix
+++ b/pkgs/by-name/fl/flatbuddy/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Flatpak development swiss army knife";
     longDescription = ''Flatpak development swiss army knife: Build, develop, update and debug flatpak applications easier.'';
     homepage = "https://github.com/tulilirockz/flatbuddy";
-    changelog = "https://github.com/tulilirockz/flatbuddy/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ nothingneko ];
     mainProgram = "flatbuddy";
