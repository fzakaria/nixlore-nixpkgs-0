From: "Emily Strunz" <e.strunz@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] generic-stack-builder: fix extraArgs default value
Date: Fri, 07 Aug 2026 21:55:35 +0000
Message-ID: <550320.patch.f7193dabcad3@nixpkgs.nixlore.dev>
In-Reply-To: <550320@nixpkgs.nixlore.dev>
References: <550320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550320/commits/f7193dabcad351b02e6a0891c497e9be3b025ac7
X-GitHub-Login: ejstrunz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/generic-stack-builder.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
index 41cd2468b159..454232bd2b2f 100644
--- a/pkgs/development/haskell-modules/generic-stack-builder.nix
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -12,7 +12,7 @@
 {
   buildInputs ? [ ],
   nativeBuildInputs ? [ ],
-  extraArgs ? [ ],
+  extraArgs ? "",
   LD_LIBRARY_PATH ? [ ],
   ghc ? depArgs.ghc,
   stack ? depArgs.stack,
