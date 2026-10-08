From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] ceph: remove redundant __structuredAttrs
Date: Thu, 08 Oct 2026 20:46:44 +0000
Message-ID: <571869.patch.cb2c34b5df79@nixpkgs.nixlore.dev>
In-Reply-To: <571869@nixpkgs.nixlore.dev>
References: <571869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571869/commits/cb2c34b5df792bc5e95e9867a26e5b124aef5047
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceph/python-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ce/ceph/python-common.nix b/pkgs/by-name/ce/ceph/python-common.nix
index 5782719df6b2..30b2e53f69ba 100644
--- a/pkgs/by-name/ce/ceph/python-common.nix
+++ b/pkgs/by-name/ce/ceph/python-common.nix
@@ -10,7 +10,6 @@ ceph-python.pkgs.buildPythonPackage (finalAttrs: {
   src = ceph-src;
 
   pyproject = true;
-  __structuredAttrs = true;
 
   sourceRoot = "${ceph-src.name}/src/python-common";
 
