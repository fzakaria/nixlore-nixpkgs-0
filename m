From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tempo: 3.1.0 -> 3.1.1
Date: Mon, 02 Nov 2026 20:12:03 +0000
Message-ID: <582390.patch.609b3708b0bb@nixpkgs.nixlore.dev>
In-Reply-To: <582390@nixpkgs.nixlore.dev>
References: <582390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582390/commits/609b3708b0bb80984290caa01d289d9339faa168
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tempo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/te/tempo/package.nix b/pkgs/by-name/te/tempo/package.nix
index a1631699b208..75916efbd3ec 100644
--- a/pkgs/by-name/te/tempo/package.nix
+++ b/pkgs/by-name/te/tempo/package.nix
@@ -7,14 +7,14 @@
 
 buildGo127Module (finalAttrs: {
   pname = "tempo";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "tempo";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-xDFB8go1dVMDQBRpcD7CkNolLOjv8pyY1kyZZPIWJ9w=";
+    hash = "sha256-p6EtNjQHM0U+fkyIL4OC5ZYrn5Md9SvQV9gPQWq4+ik=";
   };
 
   vendorHash = null;
