From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python313Packages.pyworxcloud: relax awsiotsdk
Date: Fri, 26 Sep 2025 10:20:04 +0000
Message-ID: <446302.patch.22727f84a9ca@nixpkgs.nixlore.dev>
In-Reply-To: <446302@nixpkgs.nixlore.dev>
References: <446302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446302/commits/22727f84a9caae3811ee862ea4a81c3b57fd7c20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyworxcloud/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pyworxcloud/default.nix b/pkgs/development/python-modules/pyworxcloud/default.nix
index b136a788e5d0..42b886c2f639 100644
--- a/pkgs/development/python-modules/pyworxcloud/default.nix
+++ b/pkgs/development/python-modules/pyworxcloud/default.nix
@@ -21,6 +21,8 @@ buildPythonPackage rec {
     hash = "sha256-eyMMtLgJuBIuPCyenYrHaRQIrb2tzPaIzM2UCAPPqDg=";
   };
 
+  pythonRelaxDeps = [ "awsiotsdk" ];
+
   build-system = [ poetry-core ];
 
   dependencies = [
