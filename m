From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanosvg: 0-unstable-2025-11-21 -> 0-unstable-2026-05-18
Date: Mon, 18 May 2026 10:44:25 +0000
Message-ID: <521529.patch.b40c2457381b@nixpkgs.nixlore.dev>
In-Reply-To: <521529@nixpkgs.nixlore.dev>
References: <521529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521529/commits/b40c2457381bb5151b4de5bb01b841b36de3aa6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosvg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/na/nanosvg/package.nix b/pkgs/by-name/na/nanosvg/package.nix
index 5dd78db653c9..baf35af4d9bc 100644
--- a/pkgs/by-name/na/nanosvg/package.nix
+++ b/pkgs/by-name/na/nanosvg/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "nanosvg";
-  version = "0-unstable-2025-11-21";
+  version = "0-unstable-2026-05-18";
 
   src = fetchFromGitHub {
     owner = "memononen";
     repo = "nanosvg";
-    rev = "5cefd9847949af6df13f65027fd43af5a7513633";
-    hash = "sha256-BozXqp3pNxAew+aFUbh6M3ppVQ+U7XMmMCbGT1urfWE=";
+    rev = "48120e91e64b2f409ed600cdfd6d790a49ba11ab";
+    hash = "sha256-onjmiWQPftr4AWySwJOpMLZ3WQGvUp9wj9isdUyNIPc=";
   };
 
   nativeBuildInputs = [ cmake ];
