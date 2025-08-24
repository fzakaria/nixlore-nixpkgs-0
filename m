From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exabgp: 5.0.1 -> 5.0.13
Date: Sun, 24 Aug 2025 19:20:08 +0000
Message-ID: <436553.patch.aeacc63b7a3b@nixpkgs.nixlore.dev>
In-Reply-To: <436553@nixpkgs.nixlore.dev>
References: <436553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436553/commits/aeacc63b7a3b728cb913cb77a9ea6b64ad4037f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exabgp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/exabgp/package.nix b/pkgs/by-name/ex/exabgp/package.nix
index e89e1bfea0e4..9d1e87b33646 100644
--- a/pkgs/by-name/ex/exabgp/package.nix
+++ b/pkgs/by-name/ex/exabgp/package.nix
@@ -8,14 +8,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "exabgp";
-  version = "5.0.1";
+  version = "5.0.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Exa-Networks";
     repo = "exabgp";
     tag = finalAttrs.version;
-    hash = "sha256-UFo92jS/QmwTUEAhxQnbtY9K905jiBrJujfqGIUCUOg=";
+    hash = "sha256-dV6WS4dLOkgFrLAx3iazqtiddxegIGU5fFi439FeXrM=";
   };
 
   postPatch = ''
