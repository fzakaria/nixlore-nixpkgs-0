From: "Ihar Hrachyshka" <ihrachyshka@nvidia.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openapi-generator-cli: add booxter as maintainer
Date: Tue, 23 Sep 2025 00:52:10 +0000
Message-ID: <445369.patch.eea32e0b8bab@nixpkgs.nixlore.dev>
In-Reply-To: <445369@nixpkgs.nixlore.dev>
References: <445369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445369/commits/eea32e0b8bab2f2b22dce7cd8419a1b98a284c4c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openapi-generator-cli/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openapi-generator-cli/package.nix b/pkgs/by-name/op/openapi-generator-cli/package.nix
index 96847c6e2f72..d0d5200d0b37 100644
--- a/pkgs/by-name/op/openapi-generator-cli/package.nix
+++ b/pkgs/by-name/op/openapi-generator-cli/package.nix
@@ -57,7 +57,10 @@ let
       changelog = "https://github.com/OpenAPITools/openapi-generator/releases/tag/v${version}";
       sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
       license = lib.licenses.asl20;
-      maintainers = with lib.maintainers; [ shou ];
+      maintainers = with lib.maintainers; [
+        booxter
+        shou
+      ];
       inherit mainProgram;
     };
   };
