From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-terminal: 0.14.8 -> 0.17.7
Date: Fri, 13 Nov 2026 11:08:09 +0000
Message-ID: <587610.patch.832fa43221ab@nixpkgs.nixlore.dev>
In-Reply-To: <587610@nixpkgs.nixlore.dev>
References: <587610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587610/commits/832fa43221abc67a4e2e2ade3b1110ddb9de1a62
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-terminal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-terminal/package.nix b/pkgs/by-name/op/open-terminal/package.nix
index 4464abb651be..d108f27d9910 100644
--- a/pkgs/by-name/op/open-terminal/package.nix
+++ b/pkgs/by-name/op/open-terminal/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "open-terminal";
-  version = "0.14.8";
+  version = "0.17.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-terminal";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6fnHCIdEJ3O7utV6limxAK5Dmsx0G/hjCyL2kCXz/jU=";
+    hash = "sha256-qi0Gme+8267nHRfXvvwQIDmtX8vIBXfN2vivud/PngU=";
   };
 
   build-system = with python3Packages; [ hatchling ];
