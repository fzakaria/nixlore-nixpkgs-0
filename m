From: "Levi Zim" <rsworktech@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] tracexec: add kxxt as maintainer
Date: Mon, 09 Mar 2026 14:38:14 +0000
Message-ID: <498244.patch.3f338cbb8171@nixpkgs.nixlore.dev>
In-Reply-To: <498244@nixpkgs.nixlore.dev>
References: <498244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498244/commits/3f338cbb817146d5d38709448256ceb4bae8b4a3
X-GitHub-Login: kxxt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tracexec/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tr/tracexec/package.nix b/pkgs/by-name/tr/tracexec/package.nix
index b7c74b2521f1..4f7291320cd6 100644
--- a/pkgs/by-name/tr/tracexec/package.nix
+++ b/pkgs/by-name/tr/tracexec/package.nix
@@ -75,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     mainProgram = "tracexec";
     maintainers = with lib.maintainers; [
       fpletz
+      kxxt
       nh2
     ];
     platforms = lib.platforms.linux;
