From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.monotonic-alignment-search: 0.2.0 -> 0.2.1
Date: Thu, 16 Oct 2025 03:06:46 +0000
Message-ID: <452462.patch.615711bd5afa@nixpkgs.nixlore.dev>
In-Reply-To: <452462@nixpkgs.nixlore.dev>
References: <452462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452462/commits/615711bd5afae72a2d4d3f0a98ce6499b40b911c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/monotonic-alignment-search/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monotonic-alignment-search/default.nix b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
index fd4f932dfa09..552ba96f80af 100644
--- a/pkgs/development/python-modules/monotonic-alignment-search/default.nix
+++ b/pkgs/development/python-modules/monotonic-alignment-search/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "monotonic-alignment-search";
-  version = "0.2.0";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "eginhard";
     repo = "monotonic_alignment_search";
     tag = "v${version}";
-    hash = "sha256-N714DfLyrdhhm2yWlMzUVZkQ5Ys2aOmtEcxACGM665Y=";
+    hash = "sha256-XsQDRsgwwlZAmxpsISgNYbrgnMOQIVNvzJV4ZWxswCY=";
   };
 
   build-system = [
