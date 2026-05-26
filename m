From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-security: 1.5.10 -> 1.6.1
Date: Tue, 26 May 2026 19:56:53 +0000
Message-ID: <524567.patch.4964f177514a@nixpkgs.nixlore.dev>
In-Reply-To: <524567@nixpkgs.nixlore.dev>
References: <524567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524567/commits/4964f177514aac33f10e83cf16aaa8cea7a9f5c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
index ea2c490b0c57..f38535f852b8 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-security/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-security";
-  version = "1.5.10";
+  version = "1.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andy-shady-org";
     repo = "netbox-security";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DOutzFIF/ey2o9M3sb15rmbGJyzsTXfiwC5Rqks8vxc=";
+    hash = "sha256-0vTMmQjTNSFnEVbVMkI0EOzGY2B0NR0NLbIHheppb6k=";
   };
 
   build-system = [ setuptools ];
