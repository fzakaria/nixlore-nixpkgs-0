From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] octoprint: 2.0.1 -> 2.0.3
Date: Tue, 08 Dec 2026 12:27:45 +0000
Message-ID: <599220.patch.c2c8e75eb1dd@nixpkgs.nixlore.dev>
In-Reply-To: <599220@nixpkgs.nixlore.dev>
References: <599220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599220/commits/c2c8e75eb1dd62c8706b0c217fd563c0355a38b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/octoprint/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/octoprint/package.nix b/pkgs/by-name/oc/octoprint/package.nix
index c29e9562a99b..8ec1fa127ef8 100644
--- a/pkgs/by-name/oc/octoprint/package.nix
+++ b/pkgs/by-name/oc/octoprint/package.nix
@@ -75,14 +75,14 @@ let
       (self: super: {
         octoprint = self.buildPythonPackage rec {
           pname = "OctoPrint";
-          version = "2.0.1";
+          version = "2.0.3";
           format = "setuptools";
 
           src = fetchFromGitHub {
             owner = "OctoPrint";
             repo = "OctoPrint";
             rev = version;
-            hash = "sha256-VNKc+bsWd5Pjt7s6k1kiWuYPnoxRxKeFIH74mztF+n8=";
+            hash = "sha256-XXOANb6xB9dvVlRe0emrvg/siGsakPjGeWxjqVvuQqw=";
           };
 
           propagatedBuildInputs =
