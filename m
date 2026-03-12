From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clp: 1.17.10 -> 1.17.11
Date: Thu, 12 Mar 2026 15:33:39 +0000
Message-ID: <499287.patch.396ee7cf6340@nixpkgs.nixlore.dev>
In-Reply-To: <499287@nixpkgs.nixlore.dev>
References: <499287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499287/commits/396ee7cf6340e842b2fe04691bb0fe72e12e3d69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cl/clp/package.nix b/pkgs/by-name/cl/clp/package.nix
index 5f3c55fccdf8..99f3ee2c59de 100644
--- a/pkgs/by-name/cl/clp/package.nix
+++ b/pkgs/by-name/cl/clp/package.nix
@@ -9,13 +9,13 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.17.10";
+  version = "1.17.11";
   pname = "clp";
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "Clp";
     rev = "releases/${finalAttrs.version}";
-    hash = "sha256-9IlBT6o1aHAaYw2/39XrUis72P9fesmG3B6i/e+v3mM=";
+    hash = "sha256-Gt42F6xc1XgcB6VvtaSAam8/QLJjPRHNKkx3sBFwcFg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
