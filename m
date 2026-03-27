From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-03-18 -> 0-unstable-2026-03-27
Date: Fri, 27 Mar 2026 13:24:16 +0000
Message-ID: <504101.patch.26301f0ef42a@nixpkgs.nixlore.dev>
In-Reply-To: <504101@nixpkgs.nixlore.dev>
References: <504101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504101/commits/26301f0ef42ac507cd3163aef09c19e4c127fc88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index 1862612cbbe6..b7c9743af3d5 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2026-03-18";
+    version = "0-unstable-2026-03-27";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "3810dc9d1c38b44d4e14eaf502222e7dc72f3e17";
-      hash = "sha256-EoKClu4K9oYLjzG+zhglRDeIN5PXlEnvhsyeVdRTH/w=";
+      rev = "265858ee2bd983ac3872303e5c55d2cdda5e500a";
+      hash = "sha256-G71XX6TAxeUk1Uw9HeeqK82wejnAE45qnWdQh117PDU=";
     };
 
     nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
