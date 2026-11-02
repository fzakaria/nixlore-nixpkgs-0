From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] smoked-salmon: 0.20.0 -> 0.22.0
Date: Mon, 02 Nov 2026 21:25:45 +0000
Message-ID: <582420.patch.a70013f8e22a@nixpkgs.nixlore.dev>
In-Reply-To: <582420@nixpkgs.nixlore.dev>
References: <582420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582420/commits/a70013f8e22ae01239def6267843fbb908dd98de
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sm/smoked-salmon/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smoked-salmon/package.nix b/pkgs/by-name/sm/smoked-salmon/package.nix
index 86cf8fed4bb0..0da06fd4971c 100644
--- a/pkgs/by-name/sm/smoked-salmon/package.nix
+++ b/pkgs/by-name/sm/smoked-salmon/package.nix
@@ -19,14 +19,14 @@ let
 in
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "smoked-salmon";
-  version = "0.20.0";
+  version = "0.22.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "smokin-salmon";
     repo = "smoked-salmon";
     tag = finalAttrs.version;
-    hash = "sha256-Qe9h15FHAp8h6HBvTg5YZKtANsdL/be+Gt2BXiVyGmc=";
+    hash = "sha256-rpRcy+nsEIPuGQG8r+buI1QsXJKR/sim6ElBX6xeYhg=";
   };
 
   # Upstream tends to use very narrow version constraints
