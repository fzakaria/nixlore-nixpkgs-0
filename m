From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.hibpwned: fix license
Date: Mon, 12 Oct 2026 15:05:40 +0000
Message-ID: <573240.patch.65bbd783a31a@nixpkgs.nixlore.dev>
In-Reply-To: <573240@nixpkgs.nixlore.dev>
References: <573240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573240/commits/65bbd783a31a04ca8b5b880650a405d068cceb9b
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/hibpwned/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/hibpwned/default.nix b/pkgs/development/python-modules/hibpwned/default.nix
index 19b8ed98dac4..f6664782476e 100644
--- a/pkgs/development/python-modules/hibpwned/default.nix
+++ b/pkgs/development/python-modules/hibpwned/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage (finalAttrs: {
     description = "Python API wrapper for haveibeenpwned.com";
     homepage = "https://github.com/plasticuproject/hibpwned";
     changelog = "https://github.com/plasticuproject/hibpwned/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [ fab ];
   };
 })
