From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] irpf: add rafaelrc to maintainers
Date: Tue, 03 Feb 2026 06:38:34 +0000
Message-ID: <486481.patch.b56678b03e63@nixpkgs.nixlore.dev>
In-Reply-To: <486481@nixpkgs.nixlore.dev>
References: <486481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486481/commits/b56678b03e63e9cf9c2d424605ad2a2db531eaf2
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/irpf/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ir/irpf/package.nix b/pkgs/by-name/ir/irpf/package.nix
index c77ddafde210..99cecc3c54dd 100644
--- a/pkgs/by-name/ir/irpf/package.nix
+++ b/pkgs/by-name/ir/irpf/package.nix
@@ -91,6 +91,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     maintainers = with lib.maintainers; [
       atila
+      rafaelrc
     ];
     mainProgram = "irpf";
   };
