From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] gopass: use `gitMinimal`
Date: Tue, 16 Sep 2025 09:58:23 +0000
Message-ID: <443383.patch.e42140044851@nixpkgs.nixlore.dev>
In-Reply-To: <443383@nixpkgs.nixlore.dev>
References: <443383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443383/commits/e421400448515a3c2712a7fb4e93b51afaf9dc23
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 1865a388b7af..98584bfef154 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -5,7 +5,7 @@
   buildGoModule,
   fetchFromGitHub,
   installShellFiles,
-  git,
+  gitMinimal,
   gnupg,
   xclip,
   wl-clipboard,
@@ -19,7 +19,7 @@
 let
   wrapperPath = lib.makeBinPath (
     [
-      git
+      gitMinimal
       gnupg
       xclip
     ]
