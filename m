From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inform: fix license
Date: Thu, 17 Sep 2026 11:42:44 +0000
Message-ID: <564186.patch.b79bd3f6eb73@nixpkgs.nixlore.dev>
In-Reply-To: <564186@nixpkgs.nixlore.dev>
References: <564186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564186/commits/b79bd3f6eb731ea7328ecf0145ec92faf426da58
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/development/python-modules/inform/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/inform/default.nix b/pkgs/development/python-modules/inform/default.nix
index 867aea6f6bf9..b746b9cd5b7b 100644
--- a/pkgs/development/python-modules/inform/default.nix
+++ b/pkgs/development/python-modules/inform/default.nix
@@ -53,7 +53,7 @@ buildPythonPackage (finalAttrs: {
     '';
     homepage = "https://inform.readthedocs.io";
     changelog = "https://github.com/KenKundert/inform/blob/${finalAttrs.src.tag}/doc/releases.rst";
-    license = lib.licenses.gpl3Only;
+    license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ jeremyschlatter ];
   };
 })
