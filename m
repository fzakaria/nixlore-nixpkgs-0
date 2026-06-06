From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.blinkstick: fix invalid unstable version scheme
Date: Sat, 06 Jun 2026 13:04:32 +0000
Message-ID: <528791.patch.f005f4d5e737@nixpkgs.nixlore.dev>
In-Reply-To: <528791@nixpkgs.nixlore.dev>
References: <528791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528791/commits/f005f4d5e73788540f45c626574dd0f1a4b4e6d2
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yohann Boniface <edhyjox@gmail.com>
---
 pkgs/development/python-modules/blinkstick/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/blinkstick/default.nix b/pkgs/development/python-modules/blinkstick/default.nix
index 96663e722797..61ac0b0c0670 100644
--- a/pkgs/development/python-modules/blinkstick/default.nix
+++ b/pkgs/development/python-modules/blinkstick/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage {
   pname = "blinkstick";
-  version = "unstable-2023-05-04";
+  version = "1.2.0-unstable-2023-05-04";
   pyproject = true;
 
   __structuredAttrs = true;
