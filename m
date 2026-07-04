From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hacksguard: adjust license
Date: Sat, 04 Jul 2026 09:00:03 +0000
Message-ID: <538323.patch.3d4512e239b6@nixpkgs.nixlore.dev>
In-Reply-To: <538323@nixpkgs.nixlore.dev>
References: <538323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538323/commits/3d4512e239b6c514785b7d98643c7e08ca1345d4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hacksguard/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ha/hacksguard/package.nix b/pkgs/by-name/ha/hacksguard/package.nix
index faaf681f587a..72f93cb69085 100644
--- a/pkgs/by-name/ha/hacksguard/package.nix
+++ b/pkgs/by-name/ha/hacksguard/package.nix
@@ -34,8 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Multi-threaded TUI malware analysis tool";
     homepage = "https://github.com/Rhacknarok/hacksguard";
     changelog = "https://github.com/Rhacknarok/hacksguard/releases/tag/${finalAttrs.src.tag}";
-    # https://github.com/Rhacknarok/hacksguard/issues/1
-    license = lib.licenses.unfree;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
     mainProgram = "hacksguard";
   };
