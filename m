From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fastbencode: fix license
Date: Sun, 20 Sep 2026 17:34:12 +0000
Message-ID: <565291.patch.ad1fd99ab531@nixpkgs.nixlore.dev>
In-Reply-To: <565291@nixpkgs.nixlore.dev>
References: <565291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565291/commits/ad1fd99ab5319b6517f6156b3e649e19f89d5988
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/fastbencode/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/fastbencode/default.nix b/pkgs/development/python-modules/fastbencode/default.nix
index 0428ff424fe1..8b3a9a9ff815 100644
--- a/pkgs/development/python-modules/fastbencode/default.nix
+++ b/pkgs/development/python-modules/fastbencode/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     description = "Fast implementation of bencode";
     homepage = "https://github.com/breezy-team/fastbencode";
     changelog = "https://github.com/breezy-team/fastbencode/releases/tag/v${version}";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.asl20;
     maintainers = [ ];
   };
 }
