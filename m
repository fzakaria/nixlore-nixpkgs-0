From: "alexbunt" <git@alexbunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.kernels: 0.11.7 -> 0.16.1
Date: Fri, 04 Sep 2026 15:57:09 +0000
Message-ID: <559945.patch.42403b4d9435@nixpkgs.nixlore.dev>
In-Reply-To: <559945@nixpkgs.nixlore.dev>
References: <559945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559945/commits/42403b4d943515be887f2f6cbddcfeb9432767ea
X-GitHub-Login: UnluckyParsnip
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/huggingface/kernels/releases/tag/v0.16.1
Diff: https://github.com/huggingface/kernels/compare/v0.11.7...v0.16.1
---
 pkgs/development/python-modules/kernels/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kernels/default.nix b/pkgs/development/python-modules/kernels/default.nix
index bfd5b9d4db61..191170d173d5 100644
--- a/pkgs/development/python-modules/kernels/default.nix
+++ b/pkgs/development/python-modules/kernels/default.nix
@@ -7,14 +7,14 @@
 }:
 buildPythonPackage rec {
   pname = "kernels";
-  version = "0.11.7";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "huggingface";
     repo = "kernels";
     tag = "v${version}";
-    hash = "sha256-OUOCC7ViRWqRZIUpK31ItWsNc0F87dBpAg/Lql1LWp4=";
+    hash = "sha256-mrPGykU07PwelebEitr0HDZemZ8WzBhMflBBirQnzAQ=";
   };
 
   build-system = [
