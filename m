From: "Lonny Wong" <lonnywong@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] trzsz-ssh, tsshd: add lonnywong to maintainers
Date: Sun, 29 Nov 2026 07:20:05 +0000
Message-ID: <594923.patch.0e031df9c6ff@nixpkgs.nixlore.dev>
In-Reply-To: <594923@nixpkgs.nixlore.dev>
References: <594923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594923/commits/0e031df9c6ff132f46756c96e90b3aad6c735952
X-GitHub-Login: lonnywong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trzsz-ssh/package.nix | 5 ++++-
 pkgs/by-name/ts/tsshd/package.nix     | 5 ++++-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/trzsz-ssh/package.nix b/pkgs/by-name/tr/trzsz-ssh/package.nix
index 7468e2cf31a0..f73b036f3392 100644
--- a/pkgs/by-name/tr/trzsz-ssh/package.nix
+++ b/pkgs/by-name/tr/trzsz-ssh/package.nix
@@ -38,7 +38,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://trzsz.github.io/tssh";
     changelog = "https://github.com/trzsz/trzsz-ssh/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ wineee ];
+    maintainers = with lib.maintainers; [
+      wineee
+      lonnywong
+    ];
     mainProgram = "tssh";
   };
 })
diff --git a/pkgs/by-name/ts/tsshd/package.nix b/pkgs/by-name/ts/tsshd/package.nix
index 11324869fc8e..c1b2c52fe16b 100644
--- a/pkgs/by-name/ts/tsshd/package.nix
+++ b/pkgs/by-name/ts/tsshd/package.nix
@@ -50,7 +50,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://trzsz.github.io/tsshd";
     changelog = "https://github.com/trzsz/tsshd/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ljxfstorm ];
+    maintainers = with lib.maintainers; [
+      ljxfstorm
+      lonnywong
+    ];
     mainProgram = "tsshd";
   };
 })
