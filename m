From: "mulatta" <67085791+mulatta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cbor2: 5.7.0 -> 5.8.0
Date: Sun, 08 Feb 2026 13:42:48 +0000
Message-ID: <488337.patch.f5961ad80c67@nixpkgs.nixlore.dev>
In-Reply-To: <488337@nixpkgs.nixlore.dev>
References: <488337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488337/commits/f5961ad80c6779dbe25529b37ea43393943e77ef
X-GitHub-Login: mulatta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cbor2/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cbor2/default.nix b/pkgs/development/python-modules/cbor2/default.nix
index 9a05b05faa09..dd3ecd671192 100644
--- a/pkgs/development/python-modules/cbor2/default.nix
+++ b/pkgs/development/python-modules/cbor2/default.nix
@@ -10,7 +10,6 @@
   setuptools,
   withCExtensions ? true,
 }:
-
 buildPythonPackage rec {
   pname = "cbor2";
   version = "5.8.0";
@@ -49,6 +48,5 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     maintainers = [ ];
     mainProgram = "cbor2";
-
   };
 }
