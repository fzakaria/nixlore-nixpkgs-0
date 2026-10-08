From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/48] git-appraise: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:17 +0000
Message-ID: <571819.patch.909749264c76@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/909749264c767a3e38e8d54f3f8f2d55fa425cdd
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-appraise/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-appraise/package.nix b/pkgs/by-name/gi/git-appraise/package.nix
index 6839bfa27d74..d9efa4abed81 100644
--- a/pkgs/by-name/gi/git-appraise/package.nix
+++ b/pkgs/by-name/gi/git-appraise/package.nix
@@ -8,7 +8,6 @@ buildGoModule {
   pname = "git-appraise";
   version = "0.7-unstable-2022-04-13";
 
-  strictDeps = true;
   __structuredAttrs = true;
 
   __darwinAllowLocalNetworking = true;
