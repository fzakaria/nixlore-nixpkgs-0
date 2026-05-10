From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.curated-tokenizers: 2.0.0 -> 2.0.0.dev0
Date: Sun, 10 May 2026 10:30:45 +0000
Message-ID: <518645.patch.e4730f7a5b1d@nixpkgs.nixlore.dev>
In-Reply-To: <518645@nixpkgs.nixlore.dev>
References: <518645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518645/commits/e4730f7a5b1d6fb2a49ea19dde6fdb39ff08ed25
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/curated-tokenizers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/curated-tokenizers/default.nix b/pkgs/development/python-modules/curated-tokenizers/default.nix
index fd4a4888bca7..a545c48a13d9 100644
--- a/pkgs/development/python-modules/curated-tokenizers/default.nix
+++ b/pkgs/development/python-modules/curated-tokenizers/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "curated-tokenizers";
-  version = "2.0.0";
+  version = "2.0.0.dev0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "explosion";
     repo = "curated-tokenizers";
     tag = "v${version}";
-    hash = "sha256-VkDV/9c5b8TzYlthCZ38ufbrne4rihtkmkZ/gyAQXLE=";
+    hash = "sha256-9mKbDTG45WvgMWtQ45X3fMfit42sxtVo7pg0uAIHMLs=";
     fetchSubmodules = true;
   };
 
