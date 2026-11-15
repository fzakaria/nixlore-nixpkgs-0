From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] matcha: 1.2.0 -> 1.4.1
Date: Sun, 15 Nov 2026 07:47:06 +0000
Message-ID: <588503.patch.979ce1132ede@nixpkgs.nixlore.dev>
In-Reply-To: <588503@nixpkgs.nixlore.dev>
References: <588503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588503/commits/979ce1132ede87c56ece0219b9ee9d7037469c88
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/matcha/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/matcha/package.nix b/pkgs/by-name/ma/matcha/package.nix
index 77b771241c4d..08e001654a9f 100644
--- a/pkgs/by-name/ma/matcha/package.nix
+++ b/pkgs/by-name/ma/matcha/package.nix
@@ -14,16 +14,16 @@ buildGoLatestModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "matcha";
-  version = "1.2.0";
+  version = "1.4.1";
 
   src = fetchFromGitHub {
     owner = "floatpane";
     repo = "matcha";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ou+hJIayPCquPFUtm1B3Mys1YcFzLb9FNKanuVT1qm4=";
+    hash = "sha256-wyDn4iirLXMTGQPt2BB8RHjTXHaz+MTuiGCEZQj0yqo=";
   };
 
-  vendorHash = "sha256-trWZuACD295R6RytL02nb5DKVqLZoeWXAwih1cqfMyc=";
+  vendorHash = "sha256-HsMAU8XvAXqnUvr0DZ3rHeughkNZ3G9Td2DpqC9Kxz4=";
   proxyVendor = true;
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isLinux [
