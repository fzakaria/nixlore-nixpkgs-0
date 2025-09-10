From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] anytype-heart: add kira-bruneau as maintainer
Date: Wed, 10 Sep 2025 12:37:34 +0000
Message-ID: <441753.patch.19115f94123d@nixpkgs.nixlore.dev>
In-Reply-To: <441753@nixpkgs.nixlore.dev>
References: <441753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441753/commits/19115f94123d83eb323b806e2c85f0978e995b1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70200cfca0db0655e6a2577848324e6d58aff9fa)
---
 pkgs/by-name/an/anytype-heart/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anytype-heart/package.nix b/pkgs/by-name/an/anytype-heart/package.nix
index 0c04e43d1f03..9ca1ce86cdaa 100644
--- a/pkgs/by-name/an/anytype-heart/package.nix
+++ b/pkgs/by-name/an/anytype-heart/package.nix
@@ -87,6 +87,7 @@ buildGoModule {
     maintainers = with lib.maintainers; [
       autrimpo
       adda
+      kira-bruneau
     ];
     platforms = [
       "x86_64-linux"
