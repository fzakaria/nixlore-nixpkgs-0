From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.agate: 1.14.0 -> 1.14.1
Date: Sun, 18 Jan 2026 09:14:27 +0000
Message-ID: <481264.patch.a21d0689aa24@nixpkgs.nixlore.dev>
In-Reply-To: <481264@nixpkgs.nixlore.dev>
References: <481264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481264/commits/a21d0689aa24e3bb0f0cedede4ba5760c0df6f32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/agate/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index 34659ff19f3e..6f1a714a7e3a 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "agate";
-  version = "1.14.0";
+  version = "1.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wireservice";
     repo = "agate";
     tag = version;
-    hash = "sha256-Pp5pUOycDGzymIvwWoDAaOomTsxAfDNdSGwOG5a25Hc=";
+    hash = "sha256-REo26vSWFzWsvJzmqlc5A5xEYA2TebQFW6jFRIbH53I=";
   };
 
   build-system = [ setuptools ];
