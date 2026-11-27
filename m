From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-gmessages: add logn to maintainers
Date: Fri, 27 Nov 2026 20:43:42 +0000
Message-ID: <594337.patch.00bbf53fc63a@nixpkgs.nixlore.dev>
In-Reply-To: <594337@nixpkgs.nixlore.dev>
References: <594337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594337/commits/00bbf53fc63a18386cc976448d36887dc453ba23
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 799525ac1cbfa6defff499592a617440299c342e)
---
 pkgs/by-name/ma/mautrix-gmessages/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-gmessages/package.nix b/pkgs/by-name/ma/mautrix-gmessages/package.nix
index f3dcc663d1e0..3f71dc0886a3 100644
--- a/pkgs/by-name/ma/mautrix-gmessages/package.nix
+++ b/pkgs/by-name/ma/mautrix-gmessages/package.nix
@@ -53,7 +53,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/mautrix/gmessages";
     changelog = "https://github.com/mautrix/gmessages/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ sumnerevans ];
+    maintainers = with lib.maintainers; [
+      sumnerevans
+      logn
+    ];
     mainProgram = "mautrix-gmessages";
   };
 })
