From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hunspell: remove unused arg
Date: Fri, 09 Oct 2026 16:27:22 +0000
Message-ID: <572174.patch.168f26182fe3@nixpkgs.nixlore.dev>
In-Reply-To: <572174@nixpkgs.nixlore.dev>
References: <572174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572174/commits/168f26182fe3de8a4377828760d394e5092beeb7
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/hu/hunspell/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/hu/hunspell/package.nix b/pkgs/by-name/hu/hunspell/package.nix
index 398c9e9e453b..3414a43b2e29 100644
--- a/pkgs/by-name/hu/hunspell/package.nix
+++ b/pkgs/by-name/hu/hunspell/package.nix
@@ -4,7 +4,6 @@
   autoreconfHook,
   callPackage,
   fetchFromGitHub,
-  hunspellDicts,
   ncurses,
   nix-update-script,
   readline,
