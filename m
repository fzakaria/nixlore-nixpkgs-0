From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go-arch-lint: 1.19.2 -> 1.19.3
Date: Sun, 29 Nov 2026 08:22:13 +0000
Message-ID: <594940.patch.8c0d6b779480@nixpkgs.nixlore.dev>
In-Reply-To: <594940@nixpkgs.nixlore.dev>
References: <594940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594940/commits/8c0d6b779480d4c3213e9230c68ed2c6b58e7d7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/go-arch-lint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/go-arch-lint/package.nix b/pkgs/by-name/go/go-arch-lint/package.nix
index fb46ffeeffaf..9d433345b6b9 100644
--- a/pkgs/by-name/go/go-arch-lint/package.nix
+++ b/pkgs/by-name/go/go-arch-lint/package.nix
@@ -14,13 +14,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "go-arch-lint";
-  version = "1.19.2";
+  version = "1.19.3";
 
   src = fetchFromGitHub {
     owner = "fe3dback";
     repo = "go-arch-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8P9BqA03F6xvrMMOYqBlIH5bgScgUEgJd6g51nTJb7Y=";
+    hash = "sha256-qvp2U4DwGBCIg2nNUvlWBHN2a+GWZHu1fE/PbpMlwFg=";
   };
 
   vendorHash = "sha256-ZHgggZ97U89Kz8qMNsCPTFvVtfSQ2WmFc7bg+Q9Amf4=";
