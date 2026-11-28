From: "IanHollow" <72767437+IanHollow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostty-bin: add meta.mainDarwinApp
Date: Sat, 28 Nov 2026 07:51:56 +0000
Message-ID: <594471.patch.ed5e441d9224@nixpkgs.nixlore.dev>
In-Reply-To: <594471@nixpkgs.nixlore.dev>
References: <594471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594471/commits/ed5e441d92242c3c44b3b25cb5a4e41efd611bae
X-GitHub-Login: IanHollow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (gpt-6.2-sol)
---
 pkgs/by-name/gh/ghostty-bin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghostty-bin/package.nix b/pkgs/by-name/gh/ghostty-bin/package.nix
index 91b9d3e5d578..5542c8955472 100644
--- a/pkgs/by-name/gh/ghostty-bin/package.nix
+++ b/pkgs/by-name/gh/ghostty-bin/package.nix
@@ -96,6 +96,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ Enzime ];
     mainProgram = "ghostty";
+    mainDarwinApp = "Ghostty.app";
     outputsToInstall = [
       "out"
       "man"
