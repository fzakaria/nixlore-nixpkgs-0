From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pysigma-backend-loki: 0.12.3 -> 0.12.4
Date: Mon, 04 Aug 2025 14:25:20 +0000
Message-ID: <430947.patch.a811494ad3a3@nixpkgs.nixlore.dev>
In-Reply-To: <430947@nixpkgs.nixlore.dev>
References: <430947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430947/commits/a811494ad3a313f3e4960b1c9e8ecf202176e99c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/grafana/pySigma-backend-loki/compare/refs/tags/v0.12.3...refs/tags/v0.12.4
---
 .../python-modules/pysigma-backend-loki/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-backend-loki/default.nix b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
index 983b4122dba1..1ebd91d9c197 100644
--- a/pkgs/development/python-modules/pysigma-backend-loki/default.nix
+++ b/pkgs/development/python-modules/pysigma-backend-loki/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pysigma-backend-loki";
-  version = "0.12.3";
+  version = "0.12.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pySigma-backend-loki";
     tag = "v${version}";
-    hash = "sha256-tsAtD98vWU8mB+Y3ePp2S54dSDu5R7DIDYDin+JJgSg=";
+    hash = "sha256-2VgrIJocFtMFZCTyPQZcSnNJ5XgfD+nbmJ1wvesrQoE=";
   };
 
   build-system = [ poetry-core ];
