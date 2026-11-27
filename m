From: "Benoit de Chezelles" <benoit.dechezelles@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.shtab: change license to mpl20
Date: Fri, 27 Nov 2026 18:05:20 +0000
Message-ID: <594285.patch.9e8f4b4ecd24@nixpkgs.nixlore.dev>
In-Reply-To: <594285@nixpkgs.nixlore.dev>
References: <594285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594285/commits/9e8f4b4ecd2408c2f0496137d7dac2f68057342c
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/shtab/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index e6a8548f8a64..36f58991b7e6 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -55,7 +55,7 @@ buildPythonPackage (finalAttrs: {
     mainProgram = "shtab";
     homepage = "https://tqdm.github.io/shtab/";
     changelog = "https://github.com/tqdm/shtab/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.asl20;
+    license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ fab ];
   };
 })
