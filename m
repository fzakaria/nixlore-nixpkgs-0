From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mautrix-slack: add logn to maintainers
Date: Tue, 17 Nov 2026 05:50:46 +0000
Message-ID: <589342.patch.1ce66d8f7725@nixpkgs.nixlore.dev>
In-Reply-To: <589342@nixpkgs.nixlore.dev>
References: <589342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589342/commits/1ce66d8f7725c0f1992a0cf8106970a9616b405b
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-slack/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-slack/package.nix b/pkgs/by-name/ma/mautrix-slack/package.nix
index 65be861ab205..05655aed0ecc 100644
--- a/pkgs/by-name/ma/mautrix-slack/package.nix
+++ b/pkgs/by-name/ma/mautrix-slack/package.nix
@@ -62,7 +62,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/mautrix/slack";
     changelog = "https://github.com/mautrix/slack/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ BonusPlay ];
+    maintainers = with lib.maintainers; [
+      BonusPlay
+      logn
+    ];
     mainProgram = "mautrix-slack";
   };
 })
