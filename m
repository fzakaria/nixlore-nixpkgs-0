From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] signal-desktop: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:52:17 +0000
Message-ID: <594479.patch.21d1e1cdd751@nixpkgs.nixlore.dev>
In-Reply-To: <594479@nixpkgs.nixlore.dev>
References: <594479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594479/commits/21d1e1cdd751cb4ffd1f88a7fb7a5f83867c9856
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/si/signal-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/si/signal-desktop/package.nix b/pkgs/by-name/si/signal-desktop/package.nix
index 6e1236245097..f38f82e75feb 100644
--- a/pkgs/by-name/si/signal-desktop/package.nix
+++ b/pkgs/by-name/si/signal-desktop/package.nix
@@ -376,6 +376,7 @@ stdenv.mkDerivation (finalAttrs: {
       teutat3s
     ];
     mainProgram = "signal-desktop";
+    mainDarwinApp = "Signal.app";
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
