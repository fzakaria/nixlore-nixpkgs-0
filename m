From: "fettgoenner" <paulmatti@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/18] treefmt
Date: Fri, 21 Nov 2025 18:31:07 +0000
Message-ID: <463827.patch.e64706ccb1fc@nixpkgs.nixlore.dev>
In-Reply-To: <463827@nixpkgs.nixlore.dev>
References: <463827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463827/commits/e64706ccb1fc7b299a4a4f9f60f145bc27ce6c1e
X-GitHub-Login: pmeinhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scipopt-scip/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sc/scipopt-scip/package.nix b/pkgs/by-name/sc/scipopt-scip/package.nix
index 10797f2705d2..94380ed902da 100644
--- a/pkgs/by-name/sc/scipopt-scip/package.nix
+++ b/pkgs/by-name/sc/scipopt-scip/package.nix
@@ -42,7 +42,8 @@ stdenv.mkDerivation rec {
     boost
     gfortran
     criterion
-  ] ++ lib.optional enableZimpl scipopt-zimpl;
+  ]
+  ++ lib.optional enableZimpl scipopt-zimpl;
 
   cmakeFlags = lib.optional (!enableZimpl) "-DZIMPL=OFF";
 
