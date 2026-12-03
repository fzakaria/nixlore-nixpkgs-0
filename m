From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/33] lxmf-rs: remove myself from maintainership
Date: Thu, 03 Dec 2026 22:08:31 +0000
Message-ID: <597230.patch.7af172af45e2@nixpkgs.nixlore.dev>
In-Reply-To: <597230@nixpkgs.nixlore.dev>
References: <597230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597230/commits/7af172af45e293b5dcbcac57d29a5a21e8de3c88
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lx/lxmf-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxmf-rs/package.nix b/pkgs/by-name/lx/lxmf-rs/package.nix
index 86facd808d7e..de21b9bbf08e 100644
--- a/pkgs/by-name/lx/lxmf-rs/package.nix
+++ b/pkgs/by-name/lx/lxmf-rs/package.nix
@@ -69,7 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/FreeTAKTeam/LXMF-rs";
     changelog = "https://github.com/FreeTAKTeam/LXMF-rs/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.epl20;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = [ ];
     mainProgram = "lxmf-rs";
   };
 })
