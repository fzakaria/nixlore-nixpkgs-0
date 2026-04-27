From: "isabel" <isabel@isabelroses.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fork-cleaner: correct changelog url
Date: Mon, 27 Apr 2026 19:05:21 +0000
Message-ID: <514138.patch.c79029cb0d50@nixpkgs.nixlore.dev>
In-Reply-To: <514138@nixpkgs.nixlore.dev>
References: <514138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514138/commits/c79029cb0d504272c1d670c72db39056ee20567d
X-GitHub-Login: isabelroses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fork-cleaner/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/fork-cleaner/package.nix b/pkgs/by-name/fo/fork-cleaner/package.nix
index 57e745155c6c..c5c39477f603 100644
--- a/pkgs/by-name/fo/fork-cleaner/package.nix
+++ b/pkgs/by-name/fo/fork-cleaner/package.nix
@@ -29,7 +29,7 @@ buildGoModule {
   meta = {
     description = "Quickly clean up unused forks on your GitHub account";
     homepage = "https://github.com/caarlos0/fork-cleaner";
-    changelog = "https://github.com/caarlos0/fork-cleaner/releases/tag/${version}";
+    changelog = "https://github.com/caarlos0/fork-cleaner/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ isabelroses ];
     mainProgram = "fork-cleaner";
