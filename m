From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.calver: 2025.04.17 -> 2025.10.20
Date: Tue, 21 Oct 2025 19:54:16 +0000
Message-ID: <454320.patch.6e4bfd450214@nixpkgs.nixlore.dev>
In-Reply-To: <454320@nixpkgs.nixlore.dev>
References: <454320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454320/commits/6e4bfd4502147cfa88bebe20eb25e3ca0e55e3d3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/di/calver/compare/2025.04.17...2025.10.20

Changelog: https://github.com/di/calver/releases/tag/2025.10.20
---
 pkgs/development/python-modules/calver/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/calver/default.nix b/pkgs/development/python-modules/calver/default.nix
index df45ea99e481..46a47d3c4cbd 100644
--- a/pkgs/development/python-modules/calver/default.nix
+++ b/pkgs/development/python-modules/calver/default.nix
@@ -10,14 +10,14 @@
 let
   self = buildPythonPackage rec {
     pname = "calver";
-    version = "2025.04.17";
+    version = "2025.10.20";
     pyproject = true;
 
     src = fetchFromGitHub {
       owner = "di";
       repo = "calver";
       tag = version;
-      hash = "sha256-C0l/SThDhA1DnOeMJfuh3d8R606nzyQag+cg7QqvYWY=";
+      hash = "sha256-8CfPQ4uMgKDqMMgutLdsjn/MaAVBJQAp1KqUfxzNMQw=";
     };
 
     postPatch = ''
