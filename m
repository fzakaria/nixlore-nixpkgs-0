From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshift: 4.22.0-202605222050 -> 5.0.0-202610271435
Date: Mon, 09 Nov 2026 22:53:52 +0000
Message-ID: <585756.patch.b7c6a8030b72@nixpkgs.nixlore.dev>
In-Reply-To: <585756@nixpkgs.nixlore.dev>
References: <585756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585756/commits/b7c6a8030b72c38670f903c403ecafe8ec05b6b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshift/package.nix b/pkgs/by-name/op/openshift/package.nix
index f57fac7dd087..b34d30f75e37 100644
--- a/pkgs/by-name/op/openshift/package.nix
+++ b/pkgs/by-name/op/openshift/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "openshift";
-  version = "4.22.0-202605222050";
+  version = "5.0.0-202610271435";
   gitCommit = "8f1c8b5";
 
   src = fetchFromGitHub {
     owner = "openshift";
     repo = "oc";
     tag = "openshift-clients-${finalAttrs.version}";
-    hash = "sha256-WUFeRRKymdOJfbFhut9nGAvMCI1OsanYGKCioEZSOng=";
+    hash = "sha256-/nIJOK1FqntdHhJQ+OiTQVhe0SABUUDg0Yd9+xrsHqA=";
   };
 
   vendorHash = null;
