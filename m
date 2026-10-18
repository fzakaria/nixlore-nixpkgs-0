From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netboxPlugins.netbox-bgp: 0.20.1 -> 0.20.2
Date: Sun, 18 Oct 2026 13:04:10 +0000
Message-ID: <575601.patch.5d403a4c7ea0@nixpkgs.nixlore.dev>
In-Reply-To: <575601@nixpkgs.nixlore.dev>
References: <575601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575601/commits/5d403a4c7ea086c6c1d93237c6b54287a9fa2e5a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
index 34623ed13d73..47ddadebff4d 100644
--- a/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
+++ b/pkgs/by-name/ne/netbox/plugins/netbox-bgp/package.nix
@@ -10,14 +10,14 @@ buildPythonPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox-bgp";
-  version = "0.20.1";
+  version = "0.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox-bgp";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2Cp9bQlFebjFHiwiQV/7estm/0a0OuN/6z9dVUcLrY8=";
+    hash = "sha256-uwLo7KB1gP9PDdyq+8k1RMoF1Jfr41m0R0f37IULZAc=";
   };
 
   build-system = [ setuptools ];
