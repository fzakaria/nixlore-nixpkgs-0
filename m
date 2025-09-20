From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] penelope: 0.12.4-unstable-2024-10-21 -> 0.14.8
Date: Sat, 20 Sep 2025 22:15:58 +0000
Message-ID: <444791.patch.5d84a220b3cb@nixpkgs.nixlore.dev>
In-Reply-To: <444791@nixpkgs.nixlore.dev>
References: <444791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444791/commits/5d84a220b3cb5d8450e389d2e7fb935bb87c670f
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/brightio/penelope/compare/366534d192ed279cc822da565408ea7ff48d6a60..v0.14.8
---
 pkgs/by-name/pe/penelope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/penelope/package.nix b/pkgs/by-name/pe/penelope/package.nix
index 6df9ef4da757..312ec68d46fd 100644
--- a/pkgs/by-name/pe/penelope/package.nix
+++ b/pkgs/by-name/pe/penelope/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "penelope";
-  version = "0.12.4-unstable-2024-10-21";
+  version = "0.14.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "brightio";
     repo = "penelope";
-    rev = "366534d192ed279cc822da565408ea7ff48d6a60";
-    hash = "sha256-pBEYgLyicG34HsIBSt8P9xGJEaEz9ZWyxokNyuO6mdM=";
+    tag = "v${version}";
+    hash = "sha256-m4EYP1lKte8r9Xa/xAuv6aiwMNha+B8HXUCizH0JgmI=";
   };
 
   postPatch = ''
