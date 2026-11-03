From: "devmobasa" <4170275+devmobasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wayscriber: add devmobasa to maintainers
Date: Tue, 03 Nov 2026 18:29:45 +0000
Message-ID: <582779.patch.f6c07823bc31@nixpkgs.nixlore.dev>
In-Reply-To: <582779@nixpkgs.nixlore.dev>
References: <582779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582779/commits/f6c07823bc31a1a6cf07cd18ab7e1b49ae7d715e
X-GitHub-Login: devmobasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

devmobasa is the upstream maintainer.

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/wa/wayscriber/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/wa/wayscriber/package.nix b/pkgs/by-name/wa/wayscriber/package.nix
index 2287290c7a09..349650b80871 100644
--- a/pkgs/by-name/wa/wayscriber/package.nix
+++ b/pkgs/by-name/wa/wayscriber/package.nix
@@ -92,6 +92,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       leiserfg
+      devmobasa
     ];
     mainProgram = "wayscriber";
     platforms = lib.platforms.linux;
