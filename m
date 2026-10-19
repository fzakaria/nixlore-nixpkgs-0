From: "Jonas Dedden" <jonas.dedden@blackforestlabs.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] middleclick: 3.2.0 -> 3.3.0
Date: Mon, 19 Oct 2026 13:12:17 +0000
Message-ID: <575994.patch.5c3a8c373602@nixpkgs.nixlore.dev>
In-Reply-To: <575994@nixpkgs.nixlore.dev>
References: <575994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575994/commits/5c3a8c373602781f2c06097e5e864a11ff5559b8
X-GitHub-Login: jonasdedden-bfl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/middleclick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/middleclick/package.nix b/pkgs/by-name/mi/middleclick/package.nix
index 0ab33594dc9a..668c98b37535 100644
--- a/pkgs/by-name/mi/middleclick/package.nix
+++ b/pkgs/by-name/mi/middleclick/package.nix
@@ -8,13 +8,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "middleclick";
-  version = "3.2.0";
+  version = "3.3.0";
 
   __structuredAttrs = true;
 
   src = fetchurl {
     url = "https://github.com/artginzburg/MiddleClick/releases/download/${finalAttrs.version}/MiddleClick.zip";
-    hash = "sha256-6T8XYSp3QTxefO+UI/DcnbFm1m841B14OpkOLqa6aYw=";
+    hash = "sha256-VbYVeb6hv/lXXQquVTFvgmreHPyJSNqRFRvMmd85V9o=";
   };
 
   strictDeps = true;
