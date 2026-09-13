From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] prettier: pin to pnpm 11
Date: Sun, 13 Sep 2026 16:01:14 +0000
Message-ID: <562930.patch.c653c7be60fc@nixpkgs.nixlore.dev>
In-Reply-To: <562930@nixpkgs.nixlore.dev>
References: <562930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562930/commits/c653c7be60fc3b0daa14a0306f95394a85a0976c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prettier/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prettier/package.nix b/pkgs/by-name/pr/prettier/package.nix
index 2e33ae063f62..b364900e52a0 100644
--- a/pkgs/by-name/pr/prettier/package.nix
+++ b/pkgs/by-name/pr/prettier/package.nix
@@ -6,13 +6,15 @@
   makeBinaryWrapper,
   nodejs,
   pnpmConfigHook,
-  pnpm,
+  pnpm_11,
   stdenv,
   versionCheckHook,
   yarn-berry,
   plugins ? [ ],
 }:
 let
+  pnpm = pnpm_11;
+
   ## Blame NodeJS
   exportRelativePathOf =
     let
