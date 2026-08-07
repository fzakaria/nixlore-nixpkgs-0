From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python314Packages.serializable: fix version date
Date: Fri, 07 Aug 2026 01:25:57 +0000
Message-ID: <550063.patch.8f6442ae8ab5@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/8f6442ae8ab58cecc67cb57b2158e1398d1d8440
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/iskandr/serializable/commit/ed309a6f8f2590b525fc0f93c00549223c8c944f was made at 2019-10-27
---
 pkgs/development/python-modules/serializable/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/serializable/default.nix b/pkgs/development/python-modules/serializable/default.nix
index fc4e8fe581c3..4c6552e23dab 100644
--- a/pkgs/development/python-modules/serializable/default.nix
+++ b/pkgs/development/python-modules/serializable/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage {
   pname = "serializable";
-  version = "unstable-2023-07-13";
+  version = "unstable-2019-10-27";
   format = "setuptools";
 
   src = fetchFromGitHub {
