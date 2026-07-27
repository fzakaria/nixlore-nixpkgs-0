From: "ppom" <38916722+ppom0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] winboat: remove maintainer ppom
Date: Mon, 27 Jul 2026 20:07:26 +0000
Message-ID: <546418.patch.a0280ca31d24@nixpkgs.nixlore.dev>
In-Reply-To: <546418@nixpkgs.nixlore.dev>
References: <546418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546418/commits/a0280ca31d2458142f1b0f8f7afd0aff96879472
X-GitHub-Login: ppom0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/winboat/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/wi/winboat/package.nix b/pkgs/by-name/wi/winboat/package.nix
index c3d3efa6a501..04d9951263a8 100644
--- a/pkgs/by-name/wi/winboat/package.nix
+++ b/pkgs/by-name/wi/winboat/package.nix
@@ -116,7 +116,6 @@ buildNpmPackage (finalAttrs: {
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       rexies
-      ppom
     ];
     platforms = [ "x86_64-linux" ];
   };
