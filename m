From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tkey-ssh-agent: fix license
Date: Sun, 27 Sep 2026 14:16:12 +0000
Message-ID: <567514.patch.c813ba2dcd27@nixpkgs.nixlore.dev>
In-Reply-To: <567514@nixpkgs.nixlore.dev>
References: <567514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567514/commits/c813ba2dcd27aee80256d2c5f3134c76252a0291
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/tk/tkey-ssh-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/tk/tkey-ssh-agent/package.nix b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
index 2283ebe96b27..df4845619cab 100644
--- a/pkgs/by-name/tk/tkey-ssh-agent/package.nix
+++ b/pkgs/by-name/tk/tkey-ssh-agent/package.nix
@@ -41,7 +41,7 @@ buildGoModule (finalAttrs: {
     description = "SSH Agent for TKey, the flexible open hardware/software USB security key";
     homepage = "https://tillitis.se/app/tkey-ssh-agent/";
     changelog = "https://github.com/tillitis/tkey-ssh-agent/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ bbigras ];
     mainProgram = "tkey-ssh-agent";
     platforms = lib.platforms.all;
