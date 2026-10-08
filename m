From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxigraph: add riscv64 support
Date: Thu, 08 Oct 2026 09:11:02 +0000
Message-ID: <571662.patch.085047658329@nixpkgs.nixlore.dev>
In-Reply-To: <571662@nixpkgs.nixlore.dev>
References: <571662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571662/commits/085047658329e08dbda060857ad2229552e11328
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxigraph/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ox/oxigraph/package.nix b/pkgs/by-name/ox/oxigraph/package.nix
index f82610355a65..7b0234d43853 100644
--- a/pkgs/by-name/ox/oxigraph/package.nix
+++ b/pkgs/by-name/ox/oxigraph/package.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "aarch64-darwin"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [
       astro
