From: "Fabian Beu" <5528922-Darks1de@users.noreply.gitlab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.githubkit: mark as broken
Date: Wed, 27 May 2026 20:35:52 +0000
Message-ID: <525001.patch.64e9c87fd740@nixpkgs.nixlore.dev>
In-Reply-To: <525001@nixpkgs.nixlore.dev>
References: <525001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525001/commits/64e9c87fd740c86ad403400c4abeef794a56dc47
X-GitHub-Login: Darks1de42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

uses an old library(hishel) with a removed function not available in the
version on nixpkgs
---
 pkgs/development/python-modules/githubkit/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 6d205f922b7e..e8b3e5f7fe7e 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -71,6 +71,7 @@ buildPythonPackage rec {
   ];
 
   meta = {
+    broken = true;
     description = "GitHub SDK for Python";
     homepage = "https://github.com/yanyongyu/githubkit";
     changelog = "https://github.com/yanyongyu/githubkit/releases/tag/${src.tag}";
