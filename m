From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyprojectize: 1a6 -> 1a7
Date: Sun, 24 Aug 2025 06:53:19 +0000
Message-ID: <436382.patch.fd1d33825dad@nixpkgs.nixlore.dev>
In-Reply-To: <436382@nixpkgs.nixlore.dev>
References: <436382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436382/commits/fd1d33825dadab12a6fc7678c63adee5feac00d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyprojectize/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/py/pyprojectize/package.nix b/pkgs/by-name/py/pyprojectize/package.nix
index 018963f2a6fc..c019e300f831 100644
--- a/pkgs/by-name/py/pyprojectize/package.nix
+++ b/pkgs/by-name/py/pyprojectize/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "pyprojectize";
-  version = "1a6";
+  version = "1a7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "hroncok";
     repo = "pyprojectize";
     tag = version;
-    hash = "sha256-NW74IoGdghtX2Wlxocosx8zb3Htfqq6zN9iNpICdffs=";
+    hash = "sha256-MVA8Mx+jpPrNB099BfAxGBfZWyvFTYR8q0vyspj7jSY=";
   };
 
   build-system = with python3.pkgs; [
