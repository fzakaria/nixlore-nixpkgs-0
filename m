From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ouch: add philocalyst as a maintainer
Date: Mon, 04 May 2026 20:22:13 +0000
Message-ID: <516621.patch.5ccec8487cb2@nixpkgs.nixlore.dev>
In-Reply-To: <516621@nixpkgs.nixlore.dev>
References: <516621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516621/commits/5ccec8487cb22473c5c162d7940f3210758defa8
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ou/ouch/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ou/ouch/package.nix b/pkgs/by-name/ou/ouch/package.nix
index 13f58078827c..1daca5a40e7e 100644
--- a/pkgs/by-name/ou/ouch/package.nix
+++ b/pkgs/by-name/ou/ouch/package.nix
@@ -73,6 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       psibi
       krovuxdev
+      philocalyst
     ];
     mainProgram = "ouch";
   };
