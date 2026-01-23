From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ecs-logging: 2.2.0 -> 2.3.0
Date: Fri, 23 Jan 2026 12:07:12 +0000
Message-ID: <483050.patch.ad5546fedd28@nixpkgs.nixlore.dev>
In-Reply-To: <483050@nixpkgs.nixlore.dev>
References: <483050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483050/commits/ad5546fedd28e11442f8be3d5e754731ff4d0dd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ecs-logging/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ecs-logging/default.nix b/pkgs/development/python-modules/ecs-logging/default.nix
index bbb0349e5faf..618aa11d9634 100644
--- a/pkgs/development/python-modules/ecs-logging/default.nix
+++ b/pkgs/development/python-modules/ecs-logging/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "ecs-logging";
-  version = "2.2.0";
+  version = "2.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elastic";
     repo = "ecs-logging-python";
     tag = version;
-    hash = "sha256-djCEutZqcyRfRme+omiwl3ofBUBli71TnfVu59i7vlE=";
+    hash = "sha256-YI3s+KkDPd6PVQlwpau+kgEccquo7FtfNSK278Z8B9M=";
   };
 
   nativeBuildInputs = [ flit-core ];
