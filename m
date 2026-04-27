From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] psysh: add piotrkwiecinski as maintainer
Date: Mon, 27 Apr 2026 09:53:53 +0000
Message-ID: <513966.patch.cc05f58a2920@nixpkgs.nixlore.dev>
In-Reply-To: <513966@nixpkgs.nixlore.dev>
References: <513966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513966/commits/cc05f58a2920a5457b4f1c5027318e19d1f1c3c4
X-GitHub-Login: eskytthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0972214554d3a2be83f69d32f81ef6ef6bd14dfc)
---
 pkgs/by-name/ps/psysh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
index 2ac79df58436..dfdf6b973a0a 100644
--- a/pkgs/by-name/ps/psysh/package.nix
+++ b/pkgs/by-name/ps/psysh/package.nix
@@ -47,6 +47,7 @@ php.buildComposerProject2 (finalAttrs: {
     changelog = "https://github.com/bobthecow/psysh/releases/tag/v${finalAttrs.version}";
     description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP";
     mainProgram = "psysh";
+    maintainers = [ lib.maintainers.piotrkwiecinski ];
     license = lib.licenses.mit;
     homepage = "https://psysh.org/";
   };
