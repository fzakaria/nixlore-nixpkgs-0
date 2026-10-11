From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] spike: add riscv64-linux support
Date: Sun, 11 Oct 2026 12:45:07 +0000
Message-ID: <572799.patch.73458c9a5f74@nixpkgs.nixlore.dev>
In-Reply-To: <572799@nixpkgs.nixlore.dev>
References: <572799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572799/commits/73458c9a5f74344b897bc43fc4b38a3003b95c8e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/spike/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sp/spike/package.nix b/pkgs/by-name/sp/spike/package.nix
index ed59a9b5bb09..ce563ff8e47a 100644
--- a/pkgs/by-name/sp/spike/package.nix
+++ b/pkgs/by-name/sp/spike/package.nix
@@ -50,6 +50,7 @@ stdenv.mkDerivation {
     platforms = [
       "x86_64-linux"
       "aarch64-linux"
+      "riscv64-linux"
     ];
     maintainers = with lib.maintainers; [ blitz ];
   };
