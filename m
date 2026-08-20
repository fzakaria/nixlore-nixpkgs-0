From: "Etienne Lescot" <etiennelescot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] openscreen: add etiennelescot as maintainer
Date: Thu, 20 Aug 2026 14:34:31 +0000
Message-ID: <554713.patch.2e81bce2d315@nixpkgs.nixlore.dev>
In-Reply-To: <554713@nixpkgs.nixlore.dev>
References: <554713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554713/commits/2e81bce2d3158236526960f326c3bb25f0268a12
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/op/openscreen/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/openscreen/package.nix b/pkgs/by-name/op/openscreen/package.nix
index 87e810e0a033..cf12161b1079 100644
--- a/pkgs/by-name/op/openscreen/package.nix
+++ b/pkgs/by-name/op/openscreen/package.nix
@@ -120,6 +120,7 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://openscreen.vercel.app";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
+      etiennelescot
       Renna42
     ];
     mainProgram = "openscreen";
