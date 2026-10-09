From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pylzss: fix license
Date: Fri, 09 Oct 2026 16:50:47 +0000
Message-ID: <572183.patch.f6b649b35e6b@nixpkgs.nixlore.dev>
In-Reply-To: <572183@nixpkgs.nixlore.dev>
References: <572183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572183/commits/f6b649b35e6b90bb9c50d29dd9592b04c1638fb8
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/pylzss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/pylzss/default.nix b/pkgs/development/python-modules/pylzss/default.nix
index 19d9f14f21c4..6026065e51c9 100644
--- a/pkgs/development/python-modules/pylzss/default.nix
+++ b/pkgs/development/python-modules/pylzss/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     changelog = "https://github.com/m1stadev/pylzss/releases/tag/${src.tag}";
     description = "Python library for decoding/encoding LZSS-compressed data";
     homepage = "https://github.com/m1stadev/pylzss";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.lgpl3Only;
     maintainers = [ lib.maintainers.dotlambda ];
   };
 }
