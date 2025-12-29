From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feishin: add BatteredBunny as maintainer
Date: Mon, 29 Dec 2025 18:44:32 +0000
Message-ID: <475120.patch.30aa0acc530e@nixpkgs.nixlore.dev>
In-Reply-To: <475120@nixpkgs.nixlore.dev>
References: <475120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475120/commits/30aa0acc530ebbe19d470df0f12638270a6059b5
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feishin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fe/feishin/package.nix b/pkgs/by-name/fe/feishin/package.nix
index 960e0cc39721..bd387db9a229 100644
--- a/pkgs/by-name/fe/feishin/package.nix
+++ b/pkgs/by-name/fe/feishin/package.nix
@@ -153,6 +153,7 @@ buildNpmPackage {
     platforms = lib.platforms.unix;
     mainProgram = "feishin";
     maintainers = with lib.maintainers; [
+      BatteredBunny
       onny
       jlbribeiro
     ];
