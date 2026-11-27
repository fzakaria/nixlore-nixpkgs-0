From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] adscan: 14.0.0 -> 15.0.0
Date: Fri, 27 Nov 2026 10:07:11 +0000
Message-ID: <594049.patch.46989f124509@nixpkgs.nixlore.dev>
In-Reply-To: <594049@nixpkgs.nixlore.dev>
References: <594049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594049/commits/46989f124509e191c48ea329098a18fc5665d1b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ad/adscan/package.nix b/pkgs/by-name/ad/adscan/package.nix
index 5855aaa54a5e..402212ee9dfa 100644
--- a/pkgs/by-name/ad/adscan/package.nix
+++ b/pkgs/by-name/ad/adscan/package.nix
@@ -15,14 +15,14 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "adscan";
-  version = "14.0.0";
+  version = "15.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ADScanPro";
     repo = "adscan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-z0L8AF5dYMoxPKYazXrofeBcBsI+YjkprIqnefJ9fkE=";
+    hash = "sha256-NjPFD/JLkL2O4iXzHxC+jr0YtFPsh611c3phYhuf3N4=";
   };
 
   pythonRelaxDeps = [ "credsweeper" ];
