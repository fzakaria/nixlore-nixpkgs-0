From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xastir: 2.2.2 -> 2.2.4
Date: Tue, 03 Mar 2026 00:44:37 +0000
Message-ID: <496036.patch.a5bcfbef2ebd@nixpkgs.nixlore.dev>
In-Reply-To: <496036@nixpkgs.nixlore.dev>
References: <496036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496036/commits/a5bcfbef2ebdd461f1e2734d11742849f26c7837
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xa/xastir/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index ab5a4457512d..27edbb649c6a 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "xastir";
-  version = "2.2.2";
+  version = "2.2.4";
 
   src = fetchFromGitHub {
     owner = "xastir";
     repo = "xastir";
     tag = "Release-${finalAttrs.version}";
-    hash = "sha256-bpT8F3xURo9jRxBrGGflmcLD6U7F+FTW+VAK1WCgqF4=";
+    hash = "sha256-OwP0vmxOZOyCu5L2WLfDJYFRCZ2XitjPY0Dpi9oR310=";
   };
 
   nativeBuildInputs = [
