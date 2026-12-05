From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.starlink-grpc-core: 1.3.0 -> 1.3.1
Date: Sat, 05 Dec 2026 12:40:22 +0000
Message-ID: <597915.patch.2e317c8b5c39@nixpkgs.nixlore.dev>
In-Reply-To: <597915@nixpkgs.nixlore.dev>
References: <597915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597915/commits/2e317c8b5c3960c5cda7dda8e6d77b2d20c77f5f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/starlink-grpc-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlink-grpc-core/default.nix b/pkgs/development/python-modules/starlink-grpc-core/default.nix
index 8c46f202c844..941b24c7b775 100644
--- a/pkgs/development/python-modules/starlink-grpc-core/default.nix
+++ b/pkgs/development/python-modules/starlink-grpc-core/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "starlink-grpc-core";
-  version = "1.3.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sparky8512";
     repo = "starlink-grpc-tools";
     tag = "v${version}";
-    hash = "sha256-dAm243jg+FViW/ai4MP+afQulLOy1kVFcn4YksRWZ20=";
+    hash = "sha256-I9BPaZy8gQhAZQMXq8EsnAFbRn+u9aYhUzI5+rs1O4w=";
   };
 
   pypaBuildFlags = [ "packaging" ];
