From: "goobertony" <tonygameing@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add goobertony
Date: Tue, 30 Jun 2026 12:52:38 +0000
Message-ID: <537048.patch.16667d334f0f@nixpkgs.nixlore.dev>
In-Reply-To: <537048@nixpkgs.nixlore.dev>
References: <537048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537048/commits/16667d334f0f6818605cdc58e7b77b5ee26d714d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meowfetch: nixfmt

maintainers: add goobertony
(cherry picked from commit 7359c8558c562dcee3cd1cf72811b308650bb5ea)
---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/me/meowfetch/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 46282f3a2953..9cd1d85fc5dd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10062,6 +10062,12 @@
     githubId = 2041764;
     name = "Andreas Wendleder";
   };
+  goobertony = {
+    github = "goobertony";
+    email = "tonygameing@proton.me";
+    githubId = 133613491;
+    name = "Tonii Bittersweet";
+  };
   goodrone = {
     email = "goodrone@gmail.com";
     github = "goodrone";
diff --git a/pkgs/by-name/me/meowfetch/package.nix b/pkgs/by-name/me/meowfetch/package.nix
index a147cbd3afbe..b09773b39da3 100644
--- a/pkgs/by-name/me/meowfetch/package.nix
+++ b/pkgs/by-name/me/meowfetch/package.nix
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/faynopi/meowfetch";
     changelog = "https://github.com/faynopi/meowfetch/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [goobertony ];
+    maintainers = with lib.maintainers; [ goobertony ];
     mainProgram = "meowfetch";
   };
 })
