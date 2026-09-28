From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/33] openobserve-ee: make use of `lib.licenses.mkLicense`
Date: Mon, 28 Sep 2026 21:05:13 +0000
Message-ID: <568021.patch.e0b257e7cd05@nixpkgs.nixlore.dev>
In-Reply-To: <568021@nixpkgs.nixlore.dev>
References: <568021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568021/commits/e0b257e7cd05365c2e646235a2e22a3dff6d544e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openobserve/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openobserve/package.nix b/pkgs/by-name/op/openobserve/package.nix
index 0d7bded03394..d241d279b529 100644
--- a/pkgs/by-name/op/openobserve/package.nix
+++ b/pkgs/by-name/op/openobserve/package.nix
@@ -72,7 +72,8 @@ if enableEnterprise then
     meta = commonMeta // {
       homepage = "https://openobserve.ai/";
       sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-      license = {
+      license = lib.licenses.mkLicense {
+        shortName = "openObserveEE";
         fullName = "OpenObserve Enterprise Edition License Agreement";
         url = "https://openobserve.ai/legal/enterprise-license/";
         free = false;
