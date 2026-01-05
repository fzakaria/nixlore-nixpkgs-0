From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optree: 0.18.0 -> 0.19.1
Date: Mon, 05 Jan 2026 15:34:57 +0000
Message-ID: <477187.patch.0f866b41bc78@nixpkgs.nixlore.dev>
In-Reply-To: <477187@nixpkgs.nixlore.dev>
References: <477187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477187/commits/0f866b41bc78b47feccd5d0b6e7a9e3a848910e0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/optree/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/optree/default.nix b/pkgs/development/python-modules/optree/default.nix
index e7d6f3fe4cb8..8a14c8a4dc5b 100644
--- a/pkgs/development/python-modules/optree/default.nix
+++ b/pkgs/development/python-modules/optree/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "optree";
-  version = "0.18.0";
+  version = "0.19.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "metaopt";
     repo = "optree";
     tag = "v${version}";
-    hash = "sha256-i/vn9Lo5UiY3+1Mh6FMSMjEyDcs8dtWSL3ESZ8CyHPw=";
+    hash = "sha256-pOM9HRTWfhPuLM/IviGsF7HLHL2zUjsLL1nLg2PMba0=";
   };
 
   dontUseCmakeConfigure = true;
