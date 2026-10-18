From: "EnovaMaker" <enovamaker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] srelay: add enovamaker as maintainer
Date: Sun, 18 Oct 2026 23:34:37 +0000
Message-ID: <575793.patch.ea0aee4cb8cd@nixpkgs.nixlore.dev>
In-Reply-To: <575793@nixpkgs.nixlore.dev>
References: <575793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575793/commits/ea0aee4cb8cd0e7791fee427e8088595922eddbe
X-GitHub-Login: EnovaMaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package had no maintainer; I am adopting it.

Assisted-by: Claude Code (Claude Sonnet 5.5)
---
 pkgs/by-name/sr/srelay/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sr/srelay/package.nix b/pkgs/by-name/sr/srelay/package.nix
index abaad96a81ad..f8bd6fdaa8b1 100644
--- a/pkgs/by-name/sr/srelay/package.nix
+++ b/pkgs/by-name/sr/srelay/package.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     # never built on aarch64-linux since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
     mainProgram = "srelay";
+    maintainers = with lib.maintainers; [ enovamaker ];
   };
 })
