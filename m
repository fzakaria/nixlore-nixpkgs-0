From: "Mynacol" <Mynacol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deno: Add support for riscv64-linux
Date: Tue, 12 May 2026 11:37:16 +0000
Message-ID: <519340.patch.2fb5e0f0d9bb@nixpkgs.nixlore.dev>
In-Reply-To: <519340@nixpkgs.nixlore.dev>
References: <519340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519340/commits/2fb5e0f0d9bbf9b77421246042c4534b9a61a1ba
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deno/package.nix b/pkgs/by-name/de/deno/package.nix
index bcc620b3d62d..e73bdf876747 100644
--- a/pkgs/by-name/de/deno/package.nix
+++ b/pkgs/by-name/de/deno/package.nix
@@ -270,6 +270,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
       "x86_64-darwin"
       "aarch64-darwin"
     ];
