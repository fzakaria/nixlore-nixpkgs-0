From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electrum: 4.8.1 -> 4.8.2
Date: Mon, 14 Sep 2026 06:46:28 +0000
Message-ID: <563111.patch.456225ca1246@nixpkgs.nixlore.dev>
In-Reply-To: <563111@nixpkgs.nixlore.dev>
References: <563111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563111/commits/456225ca1246996751a464982dbbb0b4cf0afc2a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/spesmilo/electrum/blob/4.8.2/RELEASE-NOTES
Diff: https://github.com/spesmilo/electrum/compare/4.8.1...4.8.2
(cherry picked from commit df2dec7b42487a41cc6bb67cb9d4bbd6ef5c8fbe)
---
 pkgs/applications/misc/electrum/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/electrum/default.nix b/pkgs/applications/misc/electrum/default.nix
index f031fbdfcb0a..c84a3f6b3129 100644
--- a/pkgs/applications/misc/electrum/default.nix
+++ b/pkgs/applications/misc/electrum/default.nix
@@ -24,12 +24,12 @@ let
 in
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "electrum";
-  version = "4.8.1";
+  version = "4.8.2";
   pyproject = true;
 
   src = fetchurl {
     url = "https://download.electrum.org/${finalAttrs.version}/Electrum-${finalAttrs.version}.tar.gz";
-    hash = "sha256-71t/YdLItZg6D5yFFVbjpveKncIv5hG7pJxu67a9/b4=";
+    hash = "sha256-84zuMzyGaYbN+zBEKPp0h6/8Qpw4U/yA6YIr1CC7wik=";
   };
 
   build-system = [ python3.pkgs.setuptools ];
