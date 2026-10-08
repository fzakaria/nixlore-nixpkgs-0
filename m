From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/48] foks: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:14 +0000
Message-ID: <571819.patch.243249687a1e@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/243249687a1eee0565ce28e03f41793ed7579342
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foks/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fo/foks/package.nix b/pkgs/by-name/fo/foks/package.nix
index 104916aeeae0..92227fdce29e 100644
--- a/pkgs/by-name/fo/foks/package.nix
+++ b/pkgs/by-name/fo/foks/package.nix
@@ -22,7 +22,6 @@ buildGoModule (finalAttrs: {
   version = "0.1.9";
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "foks-proj";
