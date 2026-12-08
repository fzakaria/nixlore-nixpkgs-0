From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.rmoriedata: fix build
Date: Tue, 08 Dec 2026 09:43:09 +0000
Message-ID: <599146.patch.41a635554670@nixpkgs.nixlore.dev>
In-Reply-To: <599146@nixpkgs.nixlore.dev>
References: <599146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599146/commits/41a635554670c548876138e033e196b920ddda88
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c1163538ad5..5e0603a70003 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -1798,6 +1798,7 @@ let
     ];
     rmatio = [ pkgs.zlib ];
     rmoriebricklayer = [ pkgs.curl ];
+    rmoriedata = [ pkgs.zlib ];
     rmumps = with pkgs; [ zlib ];
     rrd = [ pkgs.rrdtool ];
     rsbml = [ pkgs.libsbml ];
