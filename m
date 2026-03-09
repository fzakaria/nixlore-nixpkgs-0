From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gerbonara: 1.6.1 -> 1.6.2
Date: Mon, 09 Mar 2026 23:45:36 +0000
Message-ID: <498391.patch.71da30c5a572@nixpkgs.nixlore.dev>
In-Reply-To: <498391@nixpkgs.nixlore.dev>
References: <498391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498391/commits/71da30c5a572006655694e9cdcd77a631d9e59ef
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gerbonara/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gerbonara/default.nix b/pkgs/development/python-modules/gerbonara/default.nix
index 1faba0f4d8a8..f858980e5b76 100644
--- a/pkgs/development/python-modules/gerbonara/default.nix
+++ b/pkgs/development/python-modules/gerbonara/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "gerbonara";
-  version = "1.6.1";
+  version = "1.6.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jaseg";
     repo = "gerbonara";
     tag = "v${version}";
-    hash = "sha256-kzEjfM9QrT+izwyCnNdN6Bv6lk1rzqs7tfDvERzJzzI=";
+    hash = "sha256-fT13JMoOvKMxdHoagZAmIsGhU3M1S4bEmKUHae+EJcI=";
   };
 
   build-system = [ uv-build ];
