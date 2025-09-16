From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] ludusavi: add maintainer iedame
Date: Tue, 16 Sep 2025 23:29:48 +0000
Message-ID: <443599.patch.8701374136e6@nixpkgs.nixlore.dev>
In-Reply-To: <443599@nixpkgs.nixlore.dev>
References: <443599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443599/commits/8701374136e6917d1ec57cdeda586b3a029e4696
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/ludusavi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index acc6dc154f3e..b1d4711ff5f0 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -125,6 +125,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pasqui23
       megheaiulian
+      iedame
     ];
     mainProgram = "ludusavi";
   };
