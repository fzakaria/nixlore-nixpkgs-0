From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 49/49] raysession: remove redundant strictDeps
Date: Sat, 17 Oct 2026 12:32:05 +0000
Message-ID: <575230.patch.24adee8c3069@nixpkgs.nixlore.dev>
In-Reply-To: <575230@nixpkgs.nixlore.dev>
References: <575230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575230/commits/24adee8c3069634e21b3eaab1957b9d7235a53bc
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raysession/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ra/raysession/package.nix b/pkgs/by-name/ra/raysession/package.nix
index 69a3400aaa84..8eaa251cef54 100644
--- a/pkgs/by-name/ra/raysession/package.nix
+++ b/pkgs/by-name/ra/raysession/package.nix
@@ -63,8 +63,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     "RCC=${qt6.qtbase}/libexec/rcc"
   ];
 
-  strictDeps = true;
-
   postFixup = ''
     wrapPythonProgramsIn "$out/share/raysession/src" "$out ''${pythonPath[*]}"
     for file in $out/bin/*; do
