From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] checkcov: fix build
Date: Thu, 26 Mar 2026 05:41:47 +0000
Message-ID: <503602.patch.8b8fe07f450d@nixpkgs.nixlore.dev>
In-Reply-To: <503602@nixpkgs.nixlore.dev>
References: <503602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503602/commits/8b8fe07f450d25a392ce9ee474ccbf2a82f7c9b4
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/checkov/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ch/checkov/package.nix b/pkgs/by-name/ch/checkov/package.nix
index f00a2482d522..b8c1e53439ae 100644
--- a/pkgs/by-name/ch/checkov/package.nix
+++ b/pkgs/by-name/ch/checkov/package.nix
@@ -65,6 +65,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "pycep-parser"
     "rustworkx"
     "schema"
+    "tabulate"
     "termcolor"
     "urllib3"
   ];
