From: =?utf-8?q?=E6=B3=A5=E9=B0=8D?= <Holiu618@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xedit: add Holiu618 to maintainer
Date: Sat, 14 Nov 2026 10:43:34 +0000
Message-ID: <588065.patch.76c1939e7747@nixpkgs.nixlore.dev>
In-Reply-To: <588065@nixpkgs.nixlore.dev>
References: <588065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588065/commits/76c1939e774797a8bf2d3da6bf824a72b4dfca26
X-GitHub-Login: Holiu618
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xedit/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 972e417ae656..08802a423b3f 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -60,6 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     # never built on aarch64-darwin, x86_64-darwin since first introduction in nixpkgs
     broken = stdenv.hostPlatform.isDarwin;
+    maintainers = with lib.maintainers; [ Holiu618 ];
     mainProgram = "xedit";
   };
 })
