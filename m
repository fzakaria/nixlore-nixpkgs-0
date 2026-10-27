From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qtile-extras: fix tests with pytest 9
Date: Tue, 27 Oct 2026 12:22:22 +0000
Message-ID: <579639.patch.2a9e6891e3b8@nixpkgs.nixlore.dev>
In-Reply-To: <579639@nixpkgs.nixlore.dev>
References: <579639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579639/commits/2a9e6891e3b8b239ec4ac9b82a8406197c0eb766
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/qtile-extras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index c1721069024c..ac8a54b2fe00 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -85,8 +85,8 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pytestFlags = [
-    "--reruns 3"
-    "--reruns-delay 5"
+    "--reruns=3"
+    "--reruns-delay=5"
   ];
 
   preCheck = ''
