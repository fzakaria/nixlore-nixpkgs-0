From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] tt-topology: relax pyluwen
Date: Fri, 21 Aug 2026 07:18:34 +0000
Message-ID: <554963.patch.c8de0e90482f@nixpkgs.nixlore.dev>
In-Reply-To: <554963@nixpkgs.nixlore.dev>
References: <554963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554963/commits/c8de0e90482f0b24cfe440a5a3f98ab9430ce7d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-topology/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/tt-topology/package.nix b/pkgs/by-name/tt/tt-topology/package.nix
index a0195e94bfda..a726a9c47a36 100644
--- a/pkgs/by-name/tt/tt-topology/package.nix
+++ b/pkgs/by-name/tt/tt-topology/package.nix
@@ -49,6 +49,7 @@ python3Packages.buildPythonApplication rec {
     "networkx"
     "matplotlib"
     "setuptools"
+    "pyluwen"
   ];
 
   # Tests are broken
