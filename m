From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minizinc-ide: 2.10.0 -> 2.10.1
Date: Mon, 31 Aug 2026 08:02:38 +0000
Message-ID: <558287.patch.00a680d79919@nixpkgs.nixlore.dev>
In-Reply-To: <558287@nixpkgs.nixlore.dev>
References: <558287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558287/commits/00a680d7991986d019e11f434f6ff1fc128fe113
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minizinc-ide/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minizinc-ide/package.nix b/pkgs/by-name/mi/minizinc-ide/package.nix
index db80f4cea0d8..dd92bc29c756 100644
--- a/pkgs/by-name/mi/minizinc-ide/package.nix
+++ b/pkgs/by-name/mi/minizinc-ide/package.nix
@@ -19,13 +19,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "minizinc-ide";
-  version = "2.10.0";
+  version = "2.10.1";
 
   src = fetchFromGitHub {
     owner = "MiniZinc";
     repo = "MiniZincIDE";
     rev = finalAttrs.version;
-    hash = "sha256-BJpxzgvT+ujwHYiV+jrHXl5nJKXC9jzbNs3rfsI1HUU=";
+    hash = "sha256-/+wiQK4tlaYISiQEhsd02tv/2e1c1JYSyrOqGOdhvO0=";
     fetchSubmodules = true;
   };
 
