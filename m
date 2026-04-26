From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vega-cli: removed maintainer
Date: Sun, 26 Apr 2026 16:24:29 +0000
Message-ID: <513730.patch.964fef6a7902@nixpkgs.nixlore.dev>
In-Reply-To: <513730@nixpkgs.nixlore.dev>
References: <513730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513730/commits/964fef6a7902a3c558980b84c9237698e213ff80
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vega-cli/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ve/vega-cli/package.nix b/pkgs/by-name/ve/vega-cli/package.nix
index d52344184a8e..00b952f147b1 100644
--- a/pkgs/by-name/ve/vega-cli/package.nix
+++ b/pkgs/by-name/ve/vega-cli/package.nix
@@ -73,7 +73,6 @@ buildNpmPackage (finalAttrs: {
     homepage = "https://vega.github.io/vega/";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
-      pyrox0
       philocalyst
     ];
   };
