From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gitbeaker-cli: add DimitarNestorov as maintainer
Date: Wed, 26 Aug 2026 10:31:30 +0000
Message-ID: <556694.patch.f74548d81d78@nixpkgs.nixlore.dev>
In-Reply-To: <556694@nixpkgs.nixlore.dev>
References: <556694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556694/commits/f74548d81d78732fb9cf47ac768a4a5c1673434e
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitbeaker-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/gitbeaker-cli/package.nix b/pkgs/by-name/gi/gitbeaker-cli/package.nix
index 4eef47d75142..64b08c5836f7 100644
--- a/pkgs/by-name/gi/gitbeaker-cli/package.nix
+++ b/pkgs/by-name/gi/gitbeaker-cli/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/jdalrymple/gitbeaker/releases/tag/${finalAttrs.version}";
     description = "CLI Wrapper for the @gitbeaker/rest SDK";
     homepage = "https://github.com/jdalrymple/gitbeaker";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ DimitarNestorov ];
     mainProgram = "gitbeaker";
     license = lib.licenses.mit;
   };
