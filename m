From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aerospace: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:24 +0000
Message-ID: <594482.patch.620b9df0ec15@nixpkgs.nixlore.dev>
In-Reply-To: <594482@nixpkgs.nixlore.dev>
References: <594482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594482/commits/620b9df0ec15580acf4c8eb13fe8eb856d505308
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/ae/aerospace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ae/aerospace/package.nix b/pkgs/by-name/ae/aerospace/package.nix
index d509df442e33..6459d8b4f853 100644
--- a/pkgs/by-name/ae/aerospace/package.nix
+++ b/pkgs/by-name/ae/aerospace/package.nix
@@ -52,6 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     license = lib.licenses.mit;
     mainProgram = "aerospace";
+    mainDarwinApp = appName;
     homepage = "https://github.com/nikitabobko/AeroSpace";
     description = "i3-like tiling window manager for macOS";
     platforms = lib.platforms.darwin;
