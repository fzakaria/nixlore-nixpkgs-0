From: "Daniel McCarney" <daniel@binaryparadox.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hickory-dns: add cpu to maintainers
Date: Fri, 01 May 2026 16:10:29 +0000
Message-ID: <515526.patch.43c60d4f1d8b@nixpkgs.nixlore.dev>
In-Reply-To: <515526@nixpkgs.nixlore.dev>
References: <515526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515526/commits/43c60d4f1d8b4d3fbe9b9ceca6dae427ce55bc43
X-GitHub-Login: cpu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index af2aa2003423..3fd94aea4ee2 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -89,6 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       adamcstephens
       colinsane
+      cpu
     ];
     platforms = lib.platforms.linux;
     license = with lib.licenses; [
