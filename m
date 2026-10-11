From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] deadbeef: add riscv64-linux support
Date: Sun, 11 Oct 2026 06:20:43 +0000
Message-ID: <572715.patch.5c410562fc4e@nixpkgs.nixlore.dev>
In-Reply-To: <572715@nixpkgs.nixlore.dev>
References: <572715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572715/commits/5c410562fc4ef890c1685f74f05df0786cf1ecfb
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deadbeef/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/de/deadbeef/package.nix b/pkgs/by-name/de/deadbeef/package.nix
index 919017ab9d6b..c29fa77ed966 100644
--- a/pkgs/by-name/de/deadbeef/package.nix
+++ b/pkgs/by-name/de/deadbeef/package.nix
@@ -162,6 +162,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     platforms = [
       "x86_64-linux"
       "i686-linux"
+      "riscv64-linux"
     ];
     maintainers = [ ];
   };
