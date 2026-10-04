From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libsForQt5.qmltermwidget: fix invalid unstable version scheme
Date: Sun, 04 Oct 2026 14:20:47 +0000
Message-ID: <570155.patch.c6b08fda8f25@nixpkgs.nixlore.dev>
In-Reply-To: <570155@nixpkgs.nixlore.dev>
References: <570155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570155/commits/c6b08fda8f25b7b9dfe0908b15f748650b8cd474
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nixpkgs/issues/541820
---
 pkgs/development/libraries/qmltermwidget/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qmltermwidget/default.nix b/pkgs/development/libraries/qmltermwidget/default.nix
index 01e3168b30c9..da7eb0579f79 100644
--- a/pkgs/development/libraries/qmltermwidget/default.nix
+++ b/pkgs/development/libraries/qmltermwidget/default.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "qmltermwidget";
-  version = "unstable-2022-01-09";
+  version = "0.2.0-unstable-2022-01-09";
 
   src = fetchFromGitHub {
     owner = "Swordfish90";
