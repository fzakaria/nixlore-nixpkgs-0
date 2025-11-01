From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-fragments-pypi: 0.1.1 -> 0.1.2
Date: Sat, 01 Nov 2025 08:16:20 +0000
Message-ID: <457485.patch.060a9934933f@nixpkgs.nixlore.dev>
In-Reply-To: <457485@nixpkgs.nixlore.dev>
References: <457485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457485/commits/060a9934933f662c298aed85d05a08bbca6527b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/llm-fragments-pypi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-fragments-pypi/default.nix b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
index c07f2cbc4f01..33f78d7a1f93 100644
--- a/pkgs/development/python-modules/llm-fragments-pypi/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "llm-fragments-pypi";
-  version = "0.1.1";
+  version = "0.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "samueldg";
     repo = "llm-fragments-pypi";
     tag = version;
-    hash = "sha256-1XqAmuZ1WMHD6JbLbLsK9K4Uf3FvvKJD4mn1G2J/3C8=";
+    hash = "sha256-6gG7oPughxbpG0ZgKGniTfS9pJAcmXL7unru5kE2bEY=";
   };
 
   build-system = [ hatchling ];
