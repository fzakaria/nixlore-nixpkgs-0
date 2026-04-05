From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] searxng: 0-unstable-2026-03-27 -> 0-unstable-2026-04-05
Date: Sun, 05 Apr 2026 12:33:23 +0000
Message-ID: <506931.patch.06f6d2f85d5a@nixpkgs.nixlore.dev>
In-Reply-To: <506931@nixpkgs.nixlore.dev>
References: <506931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506931/commits/06f6d2f85d5a959e4ec8901081b7777b3f1f8881
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/searxng/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/se/searxng/package.nix b/pkgs/by-name/se/searxng/package.nix
index b7c9743af3d5..867d9dd1379d 100644
--- a/pkgs/by-name/se/searxng/package.nix
+++ b/pkgs/by-name/se/searxng/package.nix
@@ -13,14 +13,14 @@ in
 python.pkgs.toPythonModule (
   python.pkgs.buildPythonApplication rec {
     pname = "searxng";
-    version = "0-unstable-2026-03-27";
+    version = "0-unstable-2026-04-05";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "searxng";
       repo = "searxng";
-      rev = "265858ee2bd983ac3872303e5c55d2cdda5e500a";
-      hash = "sha256-G71XX6TAxeUk1Uw9HeeqK82wejnAE45qnWdQh117PDU=";
+      rev = "474b0a55b0cb09a3bb6e18d5579836058b075584";
+      hash = "sha256-xRI9JpF/Kx0DNZeGS1CW25j7DVq0fs6tlrGSjcl6k1Y=";
     };
 
     nativeBuildInputs = with python.pkgs; [ pythonRelaxDepsHook ];
