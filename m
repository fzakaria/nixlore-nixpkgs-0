From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.reolink-aio: 0.16.5 -> 0.16.6
Date: Thu, 27 Nov 2025 18:53:55 +0000
Message-ID: <465702.patch.2ae77cfd059b@nixpkgs.nixlore.dev>
In-Reply-To: <465702@nixpkgs.nixlore.dev>
References: <465702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465702/commits/2ae77cfd059bbbe7367ccf3aa29e629eb5295184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/starkillerOG/reolink_aio/compare/0.16.5...0.16.6

Changelog: https://github.com/starkillerOG/reolink_aio/releases/tag/0.16.6
---
 pkgs/development/python-modules/reolink-aio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reolink-aio/default.nix b/pkgs/development/python-modules/reolink-aio/default.nix
index 928e61c5c420..0c8fdd5830ff 100644
--- a/pkgs/development/python-modules/reolink-aio/default.nix
+++ b/pkgs/development/python-modules/reolink-aio/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "reolink-aio";
-  version = "0.16.5";
+  version = "0.16.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "starkillerOG";
     repo = "reolink_aio";
     tag = version;
-    hash = "sha256-crQl7zNjLijv+e+frjssUSuXMGjdcja4B325lBCkBt8=";
+    hash = "sha256-IrUu9bWBNWBM4EdzVnz76kjYMOyei+CoStVIzyqWOQw=";
   };
 
   build-system = [ setuptools ];
