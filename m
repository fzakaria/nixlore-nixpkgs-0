From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] dwl: add miniharinn to maintainers
Date: Sun, 06 Sep 2026 05:27:34 +0000
Message-ID: <560426.patch.73ed41d8c524@nixpkgs.nixlore.dev>
In-Reply-To: <560426@nixpkgs.nixlore.dev>
References: <560426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560426/commits/73ed41d8c52443ad72b8db5fd1eb75c577a550ab
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dw/dwl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/dw/dwl/package.nix b/pkgs/by-name/dw/dwl/package.nix
index ec36250ec51b..af2ab218cb93 100644
--- a/pkgs/by-name/dw/dwl/package.nix
+++ b/pkgs/by-name/dw/dwl/package.nix
@@ -113,7 +113,10 @@ stdenv.mkDerivation (finalAttrs: {
       - Tied to as few external dependencies as possible
     '';
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ evanwporter ];
+    maintainers = with lib.maintainers; [
+      evanwporter
+      miniharinn
+    ];
     inherit (wayland.meta) platforms;
     mainProgram = "dwl";
   };
