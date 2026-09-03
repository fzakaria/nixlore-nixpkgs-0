From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nvmath-python: add cuda team
Date: Thu, 03 Sep 2026 01:03:25 +0000
Message-ID: <559335.patch.8a30854e108d@nixpkgs.nixlore.dev>
In-Reply-To: <559335@nixpkgs.nixlore.dev>
References: <559335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559335/commits/8a30854e108d9b26f5a10f06381a86e0ab1e2fcf
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/development/python-modules/nvmath-python/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/nvmath-python/default.nix b/pkgs/development/python-modules/nvmath-python/default.nix
index 6797e1a17a5e..372194323841 100644
--- a/pkgs/development/python-modules/nvmath-python/default.nix
+++ b/pkgs/development/python-modules/nvmath-python/default.nix
@@ -72,7 +72,10 @@ buildPythonPackage.override { stdenv = cudaPackages_13_1.backendStdenv; } (final
     homepage = "https://pypi.org/project/nvmath-python";
     license = with lib.licenses; [ asl20 ];
     maintainers = with lib.maintainers; [ eljamm ];
-    teams = with lib.teams; [ ngi ];
+    teams = with lib.teams; [
+      cuda
+      ngi
+    ];
     broken = !cudaSupport;
   };
 })
