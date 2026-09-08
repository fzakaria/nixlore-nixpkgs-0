From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pydash: 8.0.6 -> 8.1.0
Date: Tue, 08 Sep 2026 16:33:24 +0000
Message-ID: <561321.patch.96d1cff95626@nixpkgs.nixlore.dev>
In-Reply-To: <561321@nixpkgs.nixlore.dev>
References: <561321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561321/commits/96d1cff9562654c52201ba48046de5508dc3501b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pydash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydash/default.nix b/pkgs/development/python-modules/pydash/default.nix
index 7c88c7dd6b65..a4fd4caeddbc 100644
--- a/pkgs/development/python-modules/pydash/default.nix
+++ b/pkgs/development/python-modules/pydash/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pydash";
-  version = "8.0.6";
+  version = "8.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dgilland";
     repo = "pydash";
     tag = "v${version}";
-    hash = "sha256-8DPeM9Q9NrlVF9a6vIfJLGyyB2SrWpZZRHZKqU/DT2w=";
+    hash = "sha256-0EdZQqDOOSDk0EdLrQWSvNt/xIDt8iziPZkNNRfaYnU=";
   };
 
   build-system = [ setuptools ];
