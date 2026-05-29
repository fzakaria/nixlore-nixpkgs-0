From: "Curtis Jones" <mail@curtisjones.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.proxmoxer: 2.3.0 correct revision & hash
Date: Fri, 29 May 2026 14:42:43 +0000
Message-ID: <525604.patch.74afbd0efcba@nixpkgs.nixlore.dev>
In-Reply-To: <525604@nixpkgs.nixlore.dev>
References: <525604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525604/commits/74afbd0efcbaf261b8deef712d1025a15a41375f
X-GitHub-Login: ikubetoomuzik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3dee50b updated the nix metadata not source information.
---
 pkgs/development/python-modules/proxmoxer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/proxmoxer/default.nix b/pkgs/development/python-modules/proxmoxer/default.nix
index a18670d33498..5e790c93a691 100644
--- a/pkgs/development/python-modules/proxmoxer/default.nix
+++ b/pkgs/development/python-modules/proxmoxer/default.nix
@@ -18,8 +18,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "proxmoxer";
     repo = "proxmoxer";
-    rev = "cf1bcde696537c74ef00d8e71fb86735fb4c2c79";
-    hash = "sha256-h5Sla7/4XiZSGwKstyiqs/T2Qgi13jI9YMVPqDcF3sA=";
+    rev = "99fe9814d6212c614a944ce7b3d907e05042c4fa";
+    hash = "sha256-v/QqNCzkcYk2pqr9tTeyvEEeXt4nzqooHAQEIiJitZ4=";
   };
 
   build-system = [ setuptools ];
