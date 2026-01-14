From: "lvitaly" <lvitalii@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-copilot-cli: 0.0.380 -> 0.0.382
Date: Wed, 14 Jan 2026 22:15:56 +0000
Message-ID: <480178.patch.1a9351a798da@nixpkgs.nixlore.dev>
In-Reply-To: <480178@nixpkgs.nixlore.dev>
References: <480178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480178/commits/1a9351a798daa2e01f19bf7a0132d9144e6b7d8e
X-GitHub-Login: lvitaly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/github-copilot-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gi/github-copilot-cli/package.nix b/pkgs/by-name/gi/github-copilot-cli/package.nix
index dd8c0db1b92c..e9b91385e99f 100644
--- a/pkgs/by-name/gi/github-copilot-cli/package.nix
+++ b/pkgs/by-name/gi/github-copilot-cli/package.nix
@@ -10,11 +10,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "github-copilot-cli";
-  version = "0.0.380";
+  version = "0.0.382";
 
   src = fetchzip {
     url = "https://registry.npmjs.org/@github/copilot/-/copilot-${finalAttrs.version}.tgz";
-    hash = "sha256-QClw+IEz0TBVgaQGhZVwk63Bvjb5btTtBPkHWV7Wxl0=";
+    hash = "sha256-zjxgBTufRn07B4gWhlpHWoczVdTSLufrDhfbyu/TeoE=";
   };
 
   nativeBuildInputs = [ makeBinaryWrapper ];
