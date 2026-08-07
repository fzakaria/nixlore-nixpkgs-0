From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python314Packages.clip: fix version date
Date: Fri, 07 Aug 2026 01:26:41 +0000
Message-ID: <550063.patch.791b11a859bf@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/791b11a859bf74d5fdd7675a8f57528ee14afc1c
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openai/clip/commit/d50d76daa670286dd6cacf3bcd80b5e4823fc8e1 was made at 2022-07-27
---
 pkgs/development/python-modules/clip/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/clip/default.nix b/pkgs/development/python-modules/clip/default.nix
index b22a461bd5e7..a728013d2413 100644
--- a/pkgs/development/python-modules/clip/default.nix
+++ b/pkgs/development/python-modules/clip/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage {
   pname = "clip";
-  version = "unstable-2022-11-17";
+  version = "unstable-2022-07-27";
   pyproject = true;
 
   __structuredAttrs = true;
