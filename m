From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snakemake: relax smart-open dependency (exceeded upper bound)
Date: Mon, 02 Nov 2026 20:48:50 +0000
Message-ID: <582408.patch.57aafa3cac82@nixpkgs.nixlore.dev>
In-Reply-To: <582408@nixpkgs.nixlore.dev>
References: <582408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582408/commits/57aafa3cac825e6ed42fad0e77897584919e7352
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snakemake/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sn/snakemake/package.nix b/pkgs/by-name/sn/snakemake/package.nix
index fadafe93ccba..45d64e032b17 100644
--- a/pkgs/by-name/sn/snakemake/package.nix
+++ b/pkgs/by-name/sn/snakemake/package.nix
@@ -38,6 +38,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pythonRelaxDeps = [
     "docutils"
     "packaging"
+    "smart-open"
     "sqlmodel"
   ];
   dependencies = with python3Packages; [
