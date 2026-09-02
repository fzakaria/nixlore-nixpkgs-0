From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pcffont: 0.0.33 -> 0.0.35
Date: Wed, 02 Sep 2026 23:29:14 +0000
Message-ID: <559321.patch.eab4f8740457@nixpkgs.nixlore.dev>
In-Reply-To: <559321@nixpkgs.nixlore.dev>
References: <559321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559321/commits/eab4f874045726806aba0a3cd22cc639025f0915
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pcffont/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pcffont/default.nix b/pkgs/development/python-modules/pcffont/default.nix
index f2258d3e5425..d230cd35bd8b 100644
--- a/pkgs/development/python-modules/pcffont/default.nix
+++ b/pkgs/development/python-modules/pcffont/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "pcffont";
-  version = "0.0.33";
+  version = "0.0.35";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TakWolf";
     repo = "pcffont-python";
     tag = version;
-    hash = "sha256-inK/+oQkWfhIwhUjN3TkKvyk0AAxoliSsUzR84tLt9U=";
+    hash = "sha256-/ysGjrkeH0nXFO88aMYu4uUq0Ct8IlV1mT7ETB9wJcg=";
   };
 
   build-system = [ uv-build ];
