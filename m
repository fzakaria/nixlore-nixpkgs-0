From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.oca-port: fix build
Date: Mon, 23 Mar 2026 05:41:52 +0000
Message-ID: <502413.patch.4236757d494c@nixpkgs.nixlore.dev>
In-Reply-To: <502413@nixpkgs.nixlore.dev>
References: <502413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502413/commits/4236757d494cefa11c44c392401508f43620cf8f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/oca-port/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/oca-port/default.nix b/pkgs/development/python-modules/oca-port/default.nix
index ba74b024b644..fef883bb91d2 100644
--- a/pkgs/development/python-modules/oca-port/default.nix
+++ b/pkgs/development/python-modules/oca-port/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   gitpython,
   giturlparse,
+  git-filter-repo,
   lib,
   nix-update-script,
   requests,
@@ -32,6 +33,7 @@ buildPythonPackage rec {
     giturlparse
     gitpython
     requests
+    git-filter-repo
   ];
 
   passthru.updateScript = nix-update-script { };
