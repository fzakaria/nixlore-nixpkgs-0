From: "Jon Bergerandi" <jonbergerandi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libqalculate: 5.13.0 -> 5.13.1
Date: Wed, 07 Oct 2026 10:43:10 +0000
Message-ID: <571269.patch.84f61f771e30@nixpkgs.nixlore.dev>
In-Reply-To: <571269@nixpkgs.nixlore.dev>
References: <571269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571269/commits/84f61f771e3010c48a41d0251c5b257bd0074ded
X-GitHub-Login: jontxux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Qalculate/libqalculate/releases/tag/v5.13.1

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/li/libqalculate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libqalculate/package.nix b/pkgs/by-name/li/libqalculate/package.nix
index 14c66fd64c1c..19cb28538118 100644
--- a/pkgs/by-name/li/libqalculate/package.nix
+++ b/pkgs/by-name/li/libqalculate/package.nix
@@ -26,13 +26,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libqalculate";
-  version = "5.13.0";
+  version = "5.13.1";
 
   src = fetchFromGitHub {
     owner = "qalculate";
     repo = "libqalculate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-v6Pzdroe7/Rj2/mChf8PgrWy6//aTpmMAJ9+NmvrNR0=";
+    hash = "sha256-hXSH75VUjmXXUJlKqmlWZxFWWBVH2Nbvx4sO+bRkNvE=";
   };
 
   outputs = [
