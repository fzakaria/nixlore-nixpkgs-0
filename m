From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydantic_1: 1.10.24 -> 1.10.26
Date: Mon, 22 Dec 2025 03:43:30 +0000
Message-ID: <473160.patch.296a0ca60a0e@nixpkgs.nixlore.dev>
In-Reply-To: <473160@nixpkgs.nixlore.dev>
References: <473160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473160/commits/296a0ca60a0eaf055dfc54435d145e7a379e8a38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydantic/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index da0ff4c6f6a6..ff2d948510ae 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.24";
+  version = "1.10.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "pydantic";
     tag = "v${version}";
-    hash = "sha256-eDmVpo6tI6a1lfBOU7Bvq9Wv/+I959c7krYPzZEoQig=";
+    hash = "sha256-aeKdGjjefEzYT9iYw+H/ozW7/DqKcv67WLV1KWwblgs=";
   };
 
   build-system = [
