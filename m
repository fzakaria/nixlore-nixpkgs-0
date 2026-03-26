From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nhentai: fix build
Date: Thu, 26 Mar 2026 05:50:09 +0000
Message-ID: <503605.patch.8bdfee95ee8f@nixpkgs.nixlore.dev>
In-Reply-To: <503605@nixpkgs.nixlore.dev>
References: <503605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503605/commits/8bdfee95ee8f52df7dc92e738f3ab0aa555cfc94
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nhentai/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/nh/nhentai/package.nix b/pkgs/by-name/nh/nhentai/package.nix
index dc42621d9d6a..ac88077ebddc 100644
--- a/pkgs/by-name/nh/nhentai/package.nix
+++ b/pkgs/by-name/nh/nhentai/package.nix
@@ -57,6 +57,7 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
+    "tabulate"
     "urllib3"
   ];
 
