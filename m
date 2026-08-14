From: "Vladyslav Pekker" <agilesteel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] scala-cli: sort the maintainer list
Date: Fri, 14 Aug 2026 21:12:52 +0000
Message-ID: <552789.patch.93049915a669@nixpkgs.nixlore.dev>
In-Reply-To: <552789@nixpkgs.nixlore.dev>
References: <552789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552789/commits/93049915a669232d19b308beff1c9f3f80a316ae
X-GitHub-Login: agilesteel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every other list this branch touches is alphabetic.

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sc/scala-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scala-cli/package.nix b/pkgs/by-name/sc/scala-cli/package.nix
index ac9a718e2235..67c0bf659f50 100644
--- a/pkgs/by-name/sc/scala-cli/package.nix
+++ b/pkgs/by-name/sc/scala-cli/package.nix
@@ -92,8 +92,8 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Command-line tool to interact with the Scala language";
     mainProgram = "scala-cli";
     maintainers = with lib.maintainers; [
-      kubukoz
       agilesteel
+      kubukoz
     ];
     inherit platforms;
   };
