From: "goobertony" <tonygameing@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maintainers: add goobertony
Date: Tue, 30 Jun 2026 03:26:45 +0000
Message-ID: <536880.patch.7359c8558c56@nixpkgs.nixlore.dev>
In-Reply-To: <536880@nixpkgs.nixlore.dev>
References: <536880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536880/commits/7359c8558c562dcee3cd1cf72811b308650bb5ea
X-GitHub-Login: goobertony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

meowfetch: nixfmt

maintainers: add goobertony
---
 maintainers/maintainer-list.nix       | 6 ++++++
 pkgs/by-name/me/meowfetch/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cde90b19938c..fabc8dfbef69 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10169,6 +10169,12 @@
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
