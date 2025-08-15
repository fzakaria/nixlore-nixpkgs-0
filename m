From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mavproxy: 1.8.71 -> 1.8.74
Date: Fri, 15 Aug 2025 00:20:13 +0000
Message-ID: <433850.patch.355e2d1a505a@nixpkgs.nixlore.dev>
In-Reply-To: <433850@nixpkgs.nixlore.dev>
References: <433850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433850/commits/355e2d1a505a1a6c589272c770da314ebb83bd8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/robotics/mavproxy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/science/robotics/mavproxy/default.nix b/pkgs/applications/science/robotics/mavproxy/default.nix
index fb5bd2314554..440312da1490 100644
--- a/pkgs/applications/science/robotics/mavproxy/default.nix
+++ b/pkgs/applications/science/robotics/mavproxy/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonApplication rec {
   pname = "MAVProxy";
-  version = "1.8.71";
+  version = "1.8.74";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "ArduPilot";
     repo = pname;
     tag = "v${version}";
-    hash = "sha256-A7tqV1kBCSuWHJUTdUZGcPY/r7X1edGZs6xDctpMbMI=";
+    hash = "sha256-1/bp3vlCXt4Hg36zwMKSzPSxW7xlxpfx2o+2uQixdos=";
   };
 
   propagatedBuildInputs = [
