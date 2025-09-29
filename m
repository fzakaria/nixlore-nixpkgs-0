From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iproute2mac: 1.5.4 -> 1.6.0
Date: Mon, 29 Sep 2025 07:38:21 +0000
Message-ID: <447100.patch.675ee86c6fb5@nixpkgs.nixlore.dev>
In-Reply-To: <447100@nixpkgs.nixlore.dev>
References: <447100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447100/commits/675ee86c6fb5eb05b0fa1c337bad5c20db793805
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ip/iproute2mac/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ip/iproute2mac/package.nix b/pkgs/by-name/ip/iproute2mac/package.nix
index a6c5003492a5..fda316a05fc9 100644
--- a/pkgs/by-name/ip/iproute2mac/package.nix
+++ b/pkgs/by-name/ip/iproute2mac/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "iproute2mac";
-  version = "1.5.4";
+  version = "1.6.0";
 
   src = fetchFromGitHub {
     owner = "brona";
     repo = "iproute2mac";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-hmSqJ2gc0DOXUuFrp1ZG8usjFdo07zjV/1JLs5r/E04=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-aemeZnZlnmIKdLz5Myjn51dYTvfovFPQeytJbNxbI4E=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
