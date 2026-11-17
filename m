From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mautrix-gmessages: add logn to maintainers
Date: Tue, 17 Nov 2026 05:26:59 +0000
Message-ID: <589332.patch.799525ac1cbf@nixpkgs.nixlore.dev>
In-Reply-To: <589332@nixpkgs.nixlore.dev>
References: <589332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589332/commits/799525ac1cbfa6defff499592a617440299c342e
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
