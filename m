From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uutils-coreutils: add GaetanLepage to maintainers
Date: Sun, 08 Mar 2026 21:50:45 +0000
Message-ID: <498044.patch.4fdfb0ff51b3@nixpkgs.nixlore.dev>
In-Reply-To: <498044@nixpkgs.nixlore.dev>
References: <498044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498044/commits/4fdfb0ff51b39c4675b38fdb1688f38310367793
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uu/uutils-coreutils/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uu/uutils-coreutils/package.nix b/pkgs/by-name/uu/uutils-coreutils/package.nix
index 8a99d4b75422..109aa6c20b2e 100644
--- a/pkgs/by-name/uu/uutils-coreutils/package.nix
+++ b/pkgs/by-name/uu/uutils-coreutils/package.nix
@@ -113,6 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/uutils/coreutils";
     changelog = "https://github.com/uutils/coreutils/releases/tag/${finalAttrs.version}";
     maintainers = with lib.maintainers; [
+      GaetanLepage
       siraben
       matthiasbeyer
     ];
