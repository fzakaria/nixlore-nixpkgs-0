From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yabadaba: 0.4.0 -> 0.4.1
Date: Mon, 12 Oct 2026 20:31:11 +0000
Message-ID: <573354.patch.ab929215a45e@nixpkgs.nixlore.dev>
In-Reply-To: <573354@nixpkgs.nixlore.dev>
References: <573354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573354/commits/ab929215a45e7c385450734c5248c0baa602f0ae
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yabadaba/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yabadaba/default.nix b/pkgs/development/python-modules/yabadaba/default.nix
index 5be4a31d18ee..72e5c215a760 100644
--- a/pkgs/development/python-modules/yabadaba/default.nix
+++ b/pkgs/development/python-modules/yabadaba/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "yabadaba";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "yabadaba";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-nXGQT/c+Sio3VQTqHY3SOiqJRQCQxZ/o0RCQGptcQig=";
+    hash = "sha256-K/GPHocMn4f1E4n3Tb2OOffJqR6cMvjfwYmLwBMA7N8=";
   };
 
   build-system = [ uv-build ];
