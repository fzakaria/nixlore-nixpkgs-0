From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] omniroute: update changelog url
Date: Sat, 05 Dec 2026 00:12:31 +0000
Message-ID: <597727.patch.d59108af8c1d@nixpkgs.nixlore.dev>
In-Reply-To: <597727@nixpkgs.nixlore.dev>
References: <597727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597727/commits/d59108af8c1d31dcf03004a71bc7b350ef434143
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The repo was renamed/moved some while ago, also change the changelog URL.

(cherry picked from commit 678901e6f3ab72804fd7ad7d6e490365c09e3615)
---
 pkgs/by-name/om/omniroute/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 99da79e8e208..f0e44e5f9fdb 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -112,7 +112,7 @@ buildNpmPackage (finalAttrs: {
   meta = {
     description = "AI gateway supporting 300+ providers";
     homepage = "https://omniroute.online/";
-    changelog = "https://github.com/diegosouzapw/OmniRoute/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/cheaper-inference/OmniRoute/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ mynacol ];
     mainProgram = "omniroute";
