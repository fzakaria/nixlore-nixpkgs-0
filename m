From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bearer: add mainProgram
Date: Thu, 29 Jan 2026 18:28:46 +0000
Message-ID: <485102.patch.86d377b3af24@nixpkgs.nixlore.dev>
In-Reply-To: <485102@nixpkgs.nixlore.dev>
References: <485102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485102/commits/86d377b3af2419b466fdd55c200b99a99f070ede
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/be/bearer/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/be/bearer/package.nix b/pkgs/by-name/be/bearer/package.nix
index 9703e278b869..c3702dcd7457 100644
--- a/pkgs/by-name/be/bearer/package.nix
+++ b/pkgs/by-name/be/bearer/package.nix
@@ -36,5 +36,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/Bearer/bearer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.elastic20;
     maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "bearer";
   };
 })
