From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] geogram: add riscv64-linux support
Date: Sun, 11 Oct 2026 06:50:26 +0000
Message-ID: <572720.patch.25427513ae97@nixpkgs.nixlore.dev>
In-Reply-To: <572720@nixpkgs.nixlore.dev>
References: <572720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572720/commits/25427513ae97f5453777912e839040924a171547
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogram/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ge/geogram/package.nix b/pkgs/by-name/ge/geogram/package.nix
index 6aae896f16fc..4f61552ea6cb 100644
--- a/pkgs/by-name/ge/geogram/package.nix
+++ b/pkgs/by-name/ge/geogram/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
       "x86_64-linux"
       "aarch64-linux"
       "aarch64-darwin"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [ tmarkus ];
   };
