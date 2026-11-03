From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rasm: 3.3.1 -> 3.3.2
Date: Tue, 03 Nov 2026 19:06:15 +0000
Message-ID: <582796.patch.7f7e1f768424@nixpkgs.nixlore.dev>
In-Reply-To: <582796@nixpkgs.nixlore.dev>
References: <582796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582796/commits/7f7e1f7684248b1d3440331dd28edf0b19490c57
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rasm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ra/rasm/package.nix b/pkgs/by-name/ra/rasm/package.nix
index 7aa2d19b3671..236a58b95f6b 100644
--- a/pkgs/by-name/ra/rasm/package.nix
+++ b/pkgs/by-name/ra/rasm/package.nix
@@ -7,7 +7,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rasm";
-  version = "3.3.1";
+  version = "3.3.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "EdouardBERGE";
     repo = "rasm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yfpQU+5ptEMNmC/LiwcuuSgkwSg3PA4RbnF5/kTMUNo=";
+    hash = "sha256-iYJ1if5Bpj7ygR01A8/J3unr4t7iwHN8goP8ftX8y+I=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
