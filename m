From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.py-cld: mark as broken
Date: Fri, 07 Nov 2025 02:38:34 +0000
Message-ID: <459341.patch.2d2aa258c129@nixpkgs.nixlore.dev>
In-Reply-To: <459341@nixpkgs.nixlore.dev>
References: <459341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459341/commits/2d2aa258c129137fa87e2efbab33219af5e92b86
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Depends on pymultihash, now archived.
---
 pkgs/development/python-modules/py-cid/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/py-cid/default.nix b/pkgs/development/python-modules/py-cid/default.nix
index 19966c227f02..cf6e3061ae06 100644
--- a/pkgs/development/python-modules/py-cid/default.nix
+++ b/pkgs/development/python-modules/py-cid/default.nix
@@ -52,5 +52,6 @@ buildPythonPackage rec {
     homepage = "https://github.com/ipld/py-cid";
     license = licenses.mit;
     maintainers = with maintainers; [ Luflosi ];
+    broken = true; # depends on pymultihash, now archived with no releases
   };
 }
