From: "Anton-4" <17049058+Anton-4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roc: fix changelog URL
Date: Tue, 28 Apr 2026 09:22:13 +0000
Message-ID: <514369.patch.02f67a7765ca@nixpkgs.nixlore.dev>
In-Reply-To: <514369@nixpkgs.nixlore.dev>
References: <514369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514369/commits/02f67a7765caef990429abbb2577a17ddca2f4b4
X-GitHub-Login: Anton-4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous url was 404.
Fix initiated because of  https://github.com/NixOS/nixpkgs/issues/514132
---
 pkgs/by-name/ro/roc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roc/package.nix b/pkgs/by-name/ro/roc/package.nix
index db7bd4492e71..7c4455e58447 100644
--- a/pkgs/by-name/ro/roc/package.nix
+++ b/pkgs/by-name/ro/roc/package.nix
@@ -99,7 +99,7 @@ rustPlatform.buildRustPackage {
     description = "Fast, friendly, functional programming language";
     mainProgram = "roc";
     homepage = "https://www.roc-lang.org/";
-    changelog = "https://github.com/roc-lang/roc/releases/tag/${rocVersion}";
+    changelog = "https://github.com/roc-lang/roc/releases/tag/alpha4-rolling";
     license = lib.licenses.upl;
     maintainers = [
       lib.maintainers.anton-4
