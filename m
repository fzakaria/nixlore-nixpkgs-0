From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/27] pixi: install nushell completions
Date: Mon, 19 Oct 2026 09:58:42 +0000
Message-ID: <575942.patch.89f1540f27df@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/89f1540f27df0d3cb9519190ff8cd22f2103c50d
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pi/pixi/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pi/pixi/package.nix b/pkgs/by-name/pi/pixi/package.nix
index e185acbddd32..f4a8b1e303e3 100644
--- a/pkgs/by-name/pi/pixi/package.nix
+++ b/pkgs/by-name/pi/pixi/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd pixi \
         --bash <(${emulator} $out/bin/pixi completion --shell bash) \
         --fish <(${emulator} $out/bin/pixi completion --shell fish) \
+        --nushell <(${emulator} $out/bin/pixi completion --shell nushell) \
         --zsh <(${emulator} $out/bin/pixi completion --shell zsh)
     ''
   );
