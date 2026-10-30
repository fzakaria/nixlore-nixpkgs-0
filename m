From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.asn1tools: 0.167.0 -> 0.169.0
Date: Fri, 30 Oct 2026 11:14:45 +0000
Message-ID: <580934.patch.7f9bb2bc7478@nixpkgs.nixlore.dev>
In-Reply-To: <580934@nixpkgs.nixlore.dev>
References: <580934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580934/commits/7f9bb2bc7478ba4647e1d1e0fd81c3782fb765b4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/eerimoq/asn1tools/compare/0.167.0...0.169.0

Changelog: https://github.com/eerimoq/asn1tools/releases/tag/0.169.0
---
 pkgs/development/python-modules/asn1tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asn1tools/default.nix b/pkgs/development/python-modules/asn1tools/default.nix
index fd3575e6bc77..f26c841feb50 100644
--- a/pkgs/development/python-modules/asn1tools/default.nix
+++ b/pkgs/development/python-modules/asn1tools/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "asn1tools";
-  version = "0.167.0";
+  version = "0.169.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eerimoq";
     repo = "asn1tools";
     tag = version;
-    hash = "sha256-86bdBYlAVJfd3EY8s0t6ZDRA/qZVWuHD4Jxa1n1Ke5E=";
+    hash = "sha256-zzAX56MXnAJwewpH4ZufmujgH/zWUpva75JgRxEk0wQ=";
   };
 
   build-system = [ setuptools ];
