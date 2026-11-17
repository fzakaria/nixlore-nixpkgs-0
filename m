From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mautrix-meta: add logn to maintainers
Date: Tue, 17 Nov 2026 05:56:02 +0000
Message-ID: <589344.patch.c476e7bc00b0@nixpkgs.nixlore.dev>
In-Reply-To: <589344@nixpkgs.nixlore.dev>
References: <589344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589344/commits/c476e7bc00b0c443eb39b70bc4045b3d26547ab8
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-meta/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ma/mautrix-meta/package.nix b/pkgs/by-name/ma/mautrix-meta/package.nix
index 34edd30d809f..024836a15010 100644
--- a/pkgs/by-name/ma/mautrix-meta/package.nix
+++ b/pkgs/by-name/ma/mautrix-meta/package.nix
@@ -67,6 +67,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       eyjhb
       sumnerevans
+      logn
     ];
     mainProgram = "mautrix-meta";
   };
