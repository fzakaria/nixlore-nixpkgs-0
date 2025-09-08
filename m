From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] anytype-heart: add kira-bruneau as maintainer
Date: Mon, 08 Sep 2025 02:30:39 +0000
Message-ID: <441095.patch.70200cfca0db@nixpkgs.nixlore.dev>
In-Reply-To: <441095@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095/commits/70200cfca0db0655e6a2577848324e6d58aff9fa
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
