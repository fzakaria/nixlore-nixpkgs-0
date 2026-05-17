From: "ibbem" <ibbem@ibbem.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] pass-git-helper: add ibbem as maintainer
Date: Sun, 17 May 2026 15:18:20 +0000
Message-ID: <521275.patch.1028ac4309ff@nixpkgs.nixlore.dev>
In-Reply-To: <521275@nixpkgs.nixlore.dev>
References: <521275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521275/commits/1028ac4309ff975e0178072e25692b11fab8b263
X-GitHub-Login: ibbem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/pass-git-helper/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/pass-git-helper/package.nix b/pkgs/by-name/pa/pass-git-helper/package.nix
index 36f755873c8d..1fb89e316f16 100644
--- a/pkgs/by-name/pa/pass-git-helper/package.nix
+++ b/pkgs/by-name/pa/pass-git-helper/package.nix
@@ -37,6 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [
       hmenke
+      ibbem
     ];
     mainProgram = "pass-git-helper";
   };
