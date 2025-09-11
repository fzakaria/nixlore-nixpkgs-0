From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] xonsh: wrap python programs
Date: Thu, 11 Sep 2025 21:51:10 +0000
Message-ID: <442206.patch.9e8d170caa0a@nixpkgs.nixlore.dev>
In-Reply-To: <442206@nixpkgs.nixlore.dev>
References: <442206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442206/commits/9e8d170caa0a77436f144c1ea5623e89493cb19a
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xonsh/unwrapped.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 96faca5ca7da..721d9a5dba6f 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -104,9 +104,6 @@ buildPythonPackage rec {
     "tests/completers/test_bash_completer.py"
   ];
 
-  # https://github.com/NixOS/nixpkgs/issues/248978
-  dontWrapPythonPrograms = true;
-
   env.LC_ALL = "en_US.UTF-8";
 
   postPatch = ''
