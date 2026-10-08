From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/48] explo: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:12 +0000
Message-ID: <571819.patch.e88aca3424ac@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/e88aca3424ac5b2b23e979a9f8d07ad9c93e3c69
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/explo/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ex/explo/package.nix b/pkgs/by-name/ex/explo/package.nix
index 3101a6e14b7f..433ee7978759 100644
--- a/pkgs/by-name/ex/explo/package.nix
+++ b/pkgs/by-name/ex/explo/package.nix
@@ -11,7 +11,6 @@ buildGoModule (finalAttrs: {
   pname = "explo";
   version = "1.2.0";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
