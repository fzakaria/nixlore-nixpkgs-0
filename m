From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.psd-tools: 1.12.2 -> 1.27.0
Date: Sat, 17 Oct 2026 14:54:35 +0000
Message-ID: <575293.patch.f2829c1f296c@nixpkgs.nixlore.dev>
In-Reply-To: <575293@nixpkgs.nixlore.dev>
References: <575293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575293/commits/f2829c1f296c09d5ea2c2b35f8ad083e1ad04719
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psd-tools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psd-tools/default.nix b/pkgs/development/python-modules/psd-tools/default.nix
index b3e112a03267..4b678c8ac90b 100644
--- a/pkgs/development/python-modules/psd-tools/default.nix
+++ b/pkgs/development/python-modules/psd-tools/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "psd-tools";
-  version = "1.12.2";
+  version = "1.27.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "psd-tools";
     repo = "psd-tools";
     tag = "v${version}";
-    hash = "sha256-YasCeRl9oF0ES1E9D7WXCOFTGKhQZltu7EPu6llndrM=";
+    hash = "sha256-NHkJukQYGzfXp1FMvCPEMW7pxVPWiyt3jgjTBE2WDQA=";
   };
 
   build-system = [
