From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] healthchecks: 4.0 -> 4.1
Date: Mon, 23 Mar 2026 12:19:11 +0000
Message-ID: <502573.patch.da3f284dbdab@nixpkgs.nixlore.dev>
In-Reply-To: <502573@nixpkgs.nixlore.dev>
References: <502573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502573/commits/da3f284dbdab4caf5f5d5582b5eb05290eb86b04
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- bump `healthchecks` from 4.0 to 4.1

resolves #502556
---
 pkgs/by-name/he/healthchecks/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/he/healthchecks/package.nix b/pkgs/by-name/he/healthchecks/package.nix
index 85658a0d8479..f4d63e41f8cf 100644
--- a/pkgs/by-name/he/healthchecks/package.nix
+++ b/pkgs/by-name/he/healthchecks/package.nix
@@ -15,14 +15,14 @@ let
 in
 py.pkgs.buildPythonApplication rec {
   pname = "healthchecks";
-  version = "4.0";
+  version = "4.1";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "healthchecks";
     repo = "healthchecks";
     tag = "v${version}";
-    sha256 = "sha256-gRFqtxpXvHtiYApIpYbTVl2GrY4VfYktl58ZLNvzXPs=";
+    sha256 = "sha256-zRPMa+AEE/wFP3FiYf+BdS3CduhWyGpvgg6/rlZrk7s=";
   };
 
   propagatedBuildInputs = with py.pkgs; [
