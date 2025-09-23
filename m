From: "William Bezuidenhout" <william.bezuidenhout@sourcegraph.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] add burmudar as amp-cli maintainer
Date: Tue, 23 Sep 2025 10:31:49 +0000
Message-ID: <445498.patch.beb4a5b188db@nixpkgs.nixlore.dev>
In-Reply-To: <445498@nixpkgs.nixlore.dev>
References: <445498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445498/commits/beb4a5b188db3416f9d06e7e943bc0d24999f445
X-GitHub-Login: burmudar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/amp-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/am/amp-cli/package.nix b/pkgs/by-name/am/amp-cli/package.nix
index 72b03dbfa0c7..8785e649825c 100644
--- a/pkgs/by-name/am/amp-cli/package.nix
+++ b/pkgs/by-name/am/amp-cli/package.nix
@@ -82,6 +82,7 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
       keegancsmith
+      burmudar
     ];
     mainProgram = "amp";
   };
