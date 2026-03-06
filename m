From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rust-addr2line: add myself to maintainers
Date: Fri, 06 Mar 2026 13:25:50 +0000
Message-ID: <497221.patch.2782f894a979@nixpkgs.nixlore.dev>
In-Reply-To: <497221@nixpkgs.nixlore.dev>
References: <497221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497221/commits/2782f894a979f32fe1d815c59426e8354448d843
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rust-addr2line/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rust-addr2line/package.nix b/pkgs/by-name/ru/rust-addr2line/package.nix
index 080efe047c50..4b0d5dce9441 100644
--- a/pkgs/by-name/ru/rust-addr2line/package.nix
+++ b/pkgs/by-name/ru/rust-addr2line/package.nix
@@ -33,7 +33,10 @@ rustPlatform.buildRustPackage rec {
       mit
       asl20
     ];
-    maintainers = [ lib.maintainers.axka ];
+    maintainers = [
+      lib.maintainers.axka
+      lib.maintainers.flokli
+    ];
     mainProgram = "addr2line";
   };
 }
