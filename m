From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] golazo: Enable strictDeps
Date: Fri, 12 Jun 2026 04:26:23 +0000
Message-ID: <530925.patch.03a6e4d69064@nixpkgs.nixlore.dev>
In-Reply-To: <530925@nixpkgs.nixlore.dev>
References: <530925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530925/commits/03a6e4d69064bc245e6fdf2ddf3e46abaf82da21
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golazo/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/golazo/package.nix b/pkgs/by-name/go/golazo/package.nix
index 99506cefaecb..9988aa0a5290 100644
--- a/pkgs/by-name/go/golazo/package.nix
+++ b/pkgs/by-name/go/golazo/package.nix
@@ -28,6 +28,7 @@ buildGoModule (finalAttrs: {
   ];
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "v";
