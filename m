From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-linear-attention: fix formatting
Date: Tue, 27 Oct 2026 02:41:49 +0000
Message-ID: <579492.patch.81014aed5ad5@nixpkgs.nixlore.dev>
In-Reply-To: <579492@nixpkgs.nixlore.dev>
References: <579492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579492/commits/81014aed5ad52ac225f790b44ac84f196ea2d383
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flash-linear-attention/default.nix            | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
index 9f6a8ba6bd16..1315814f983c 100644
--- a/pkgs/development/python-modules/flash-linear-attention/default.nix
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -29,7 +29,6 @@ buildPythonPackage (finalAttrs: {
   inherit (fla-core) version src;
   pyproject = true;
 
-
   # Only ships fla/{layers,models}. The rest of `fla` is provided by fla-core.
   postPatch = ''
     python -c "import sys; sys.path.insert(0, 'scripts'); import build_packages; build_packages.build_split_packages('split')"
