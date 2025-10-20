From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] world-wall-clock: 1.0.4 -> 1.0.5
Date: Mon, 20 Oct 2025 19:40:59 +0000
Message-ID: <453964.patch.f31c99b358ab@nixpkgs.nixlore.dev>
In-Reply-To: <453964@nixpkgs.nixlore.dev>
References: <453964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453964/commits/f31c99b358abf76dadbd6fde693b45b1b5a08db4
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wo/world-wall-clock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/world-wall-clock/package.nix b/pkgs/by-name/wo/world-wall-clock/package.nix
index 935bf4330721..d5c528750211 100644
--- a/pkgs/by-name/wo/world-wall-clock/package.nix
+++ b/pkgs/by-name/wo/world-wall-clock/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "world-wall-clock";
-  version = "0.1.4";
+  version = "0.1.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ddelabru";
     repo = "world-wall-clock";
     tag = "v${version}";
-    hash = "sha256-OTBYSStCFBrZ8JutrhyyJpi7vRvBAUK0EKTtjvbi13I=";
+    hash = "sha256-gwJvoXSq8H+sMTyBEA1N+KxnkGxyt5Ev+V3awCBiILg=";
   };
 
   build-system = with python3.pkgs; [ poetry-core ];
