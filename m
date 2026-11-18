From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tt-smi: 6.8.0 -> 6.8.1
Date: Wed, 18 Nov 2026 08:13:30 +0000
Message-ID: <589808.patch.f763570cc6ca@nixpkgs.nixlore.dev>
In-Reply-To: <589808@nixpkgs.nixlore.dev>
References: <589808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589808/commits/f763570cc6ca7c9c0e95db4f8138933f4b444ac0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/tt-smi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tt/tt-smi/package.nix b/pkgs/by-name/tt/tt-smi/package.nix
index 5408513ecee8..122b4b4ce5c7 100644
--- a/pkgs/by-name/tt/tt-smi/package.nix
+++ b/pkgs/by-name/tt/tt-smi/package.nix
@@ -8,14 +8,14 @@
 }:
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "tt-smi";
-  version = "6.8.0";
+  version = "6.8.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tenstorrent";
     repo = "tt-smi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/2svx3Db6jOAw7K15wj05kgye/FkF6B+bFmUJDMzdxk=";
+    hash = "sha256-5rTDapc4GtpB1I1/rGLuaVu8m8DtiKCZXsoRg/UPunY=";
   };
 
   build-system = with python3Packages; [ setuptools ];
