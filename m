From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.echo: 0.12.1 -> 0.16.0
Date: Sun, 29 Mar 2026 14:03:33 +0000
Message-ID: <504695.patch.a5b4aa9fbbc1@nixpkgs.nixlore.dev>
In-Reply-To: <504695@nixpkgs.nixlore.dev>
References: <504695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504695/commits/a5b4aa9fbbc10caae865f93d46708a76357f6b6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/echo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/echo/default.nix b/pkgs/development/python-modules/echo/default.nix
index 12450ff696fc..39fbbfe1e4a1 100644
--- a/pkgs/development/python-modules/echo/default.nix
+++ b/pkgs/development/python-modules/echo/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "echo";
-  version = "0.12.1";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "glue-viz";
     repo = "echo";
     tag = "v${version}";
-    sha256 = "sha256-36uT2FpOzwuNMM4GhlTuYCSo8j7waIQgWOCN6maKaiY=";
+    sha256 = "sha256-ET8KZH6ggsU2XJnHFGx78Ypdv3SF4kESiXWBRUttuLY=";
   };
 
   build-system = [
