From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/48] converged-security-suite: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:08 +0000
Message-ID: <571819.patch.65bbaf5b4353@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/65bbaf5b4353a17eb5729004b7d83088c55f24a0
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/converged-security-suite/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/co/converged-security-suite/package.nix b/pkgs/by-name/co/converged-security-suite/package.nix
index 402989797831..a7a6e92b0ce5 100644
--- a/pkgs/by-name/co/converged-security-suite/package.nix
+++ b/pkgs/by-name/co/converged-security-suite/package.nix
@@ -9,7 +9,6 @@ buildGoModule (finalAttrs: {
 
   version = "2.8.2";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
