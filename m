From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/48] github-act-runner: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:20 +0000
Message-ID: <571819.patch.31e3dd80c60d@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/31e3dd80c60d295aaf5210bcadc954dd990c50fc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-act-runner/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/github-act-runner/package.nix b/pkgs/by-name/gi/github-act-runner/package.nix
index d1c1a04cc61c..45ead4c5b7a6 100644
--- a/pkgs/by-name/gi/github-act-runner/package.nix
+++ b/pkgs/by-name/gi/github-act-runner/package.nix
@@ -40,7 +40,6 @@ buildGoModule (finalAttrs: {
   '';
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   nativeInstallCheckInputs = [
     versionCheckHook
