From: "Rebecca Turner" <rebeccat@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.git-revise: Remove redundant `rec`
Date: Tue, 16 Jun 2026 17:42:12 +0000
Message-ID: <532390.patch.96402cbd9bbf@nixpkgs.nixlore.dev>
In-Reply-To: <532390@nixpkgs.nixlore.dev>
References: <532390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532390/commits/96402cbd9bbf1d49e0ab0665fa4cae44a3d69b41
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After pointing the `meta.changelog` attr to the `CHANGELOG.md` on
`main`, the `rec` isn't used for anything.
---
 pkgs/development/python-modules/git-revise/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/git-revise/default.nix b/pkgs/development/python-modules/git-revise/default.nix
index afd01dcad68c..12cc6f7e715a 100644
--- a/pkgs/development/python-modules/git-revise/default.nix
+++ b/pkgs/development/python-modules/git-revise/default.nix
@@ -8,7 +8,7 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage {
   pname = "git-revise";
   version = "0.7.0-unstable-2025-01-28";
   format = "setuptools";
