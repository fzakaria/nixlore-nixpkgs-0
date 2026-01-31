From: "Andrew Voynov" <andrewvoynov.b@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] tytanic: add andrew15-5 to maintainers
Date: Sat, 31 Jan 2026 17:09:47 +0000
Message-ID: <485667.patch.f4ff45272576@nixpkgs.nixlore.dev>
In-Reply-To: <485667@nixpkgs.nixlore.dev>
References: <485667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485667/commits/f4ff4527257654c77293105dc65f552509ffe65a
X-GitHub-Login: Andrew15-5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tytanic/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ty/tytanic/package.nix b/pkgs/by-name/ty/tytanic/package.nix
index e15520c79856..c2a485a83580 100644
--- a/pkgs/by-name/ty/tytanic/package.nix
+++ b/pkgs/by-name/ty/tytanic/package.nix
@@ -82,6 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ];
     mainProgram = "tt";
     maintainers = with lib.maintainers; [
+      andrew15-5
       apcamargo
     ];
   };
