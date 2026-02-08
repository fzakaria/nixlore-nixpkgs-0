From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] psysh: add piotrkwiecinski as maintainer
Date: Sun, 08 Feb 2026 12:02:01 +0000
Message-ID: <488301.patch.0972214554d3@nixpkgs.nixlore.dev>
In-Reply-To: <488301@nixpkgs.nixlore.dev>
References: <488301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488301/commits/0972214554d3a2be83f69d32f81ef6ef6bd14dfc
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/psysh/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ps/psysh/package.nix b/pkgs/by-name/ps/psysh/package.nix
index 69c097186239..71b4f2a0e422 100644
--- a/pkgs/by-name/ps/psysh/package.nix
+++ b/pkgs/by-name/ps/psysh/package.nix
@@ -46,6 +46,7 @@ php.buildComposerProject2 (finalAttrs: {
     changelog = "https://github.com/bobthecow/psysh/releases/tag/v${finalAttrs.version}";
     description = "PsySH is a runtime developer console, interactive debugger and REPL for PHP";
     mainProgram = "psysh";
+    maintainers = [ lib.maintainers.piotrkwiecinski ];
     license = lib.licenses.mit;
     homepage = "https://psysh.org/";
   };
