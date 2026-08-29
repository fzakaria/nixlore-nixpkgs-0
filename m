From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bbot: adjust changelog URL
Date: Sat, 29 Aug 2026 18:16:53 +0000
Message-ID: <557770.patch.8d904ff420b9@nixpkgs.nixlore.dev>
In-Reply-To: <557770@nixpkgs.nixlore.dev>
References: <557770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557770/commits/8d904ff420b93570b5155360dda83a8043a40041
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bb/bbot/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bb/bbot/package.nix b/pkgs/by-name/bb/bbot/package.nix
index 365f2524d90a..fcb49bd519c8 100644
--- a/pkgs/by-name/bb/bbot/package.nix
+++ b/pkgs/by-name/bb/bbot/package.nix
@@ -77,7 +77,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   meta = {
     description = "OSINT automation for hackers";
     homepage = "https://github.com/blacklanternsecurity/bbot";
-    changelog = "https://github.com/blacklanternsecurity/bbot/releases/tag/${finalAttrs.version}";
+    changelog = "https://github.com/blacklanternsecurity/bbot/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       fab
