From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] anytype: add kira-bruneau as maintainer
Date: Mon, 08 Sep 2025 02:30:42 +0000
Message-ID: <441095.patch.1d858859e994@nixpkgs.nixlore.dev>
In-Reply-To: <441095@nixpkgs.nixlore.dev>
References: <441095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441095/commits/1d858859e99415680db371c2e074f5eadb81bc04
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/anytype/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/an/anytype/package.nix b/pkgs/by-name/an/anytype/package.nix
index f2132ac89cd5..68450352d785 100644
--- a/pkgs/by-name/an/anytype/package.nix
+++ b/pkgs/by-name/an/anytype/package.nix
@@ -126,6 +126,7 @@ buildNpmPackage {
     maintainers = with lib.maintainers; [
       autrimpo
       adda
+      kira-bruneau
     ];
     platforms = [
       "x86_64-linux"
