From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.google-cloud-error-reporting: migrate to finalAttrs
Date: Tue, 01 Dec 2026 00:03:55 +0000
Message-ID: <595869.patch.1b116a3f0ddf@nixpkgs.nixlore.dev>
In-Reply-To: <595869@nixpkgs.nixlore.dev>
References: <595869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595869/commits/1b116a3f0ddf726f5a30f536c6672353dc7a076d
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/google-cloud-error-reporting/default.nix      | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
index e49fa016b620..fbcf46eb4f6f 100644
--- a/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
+++ b/pkgs/development/python-modules/google-cloud-error-reporting/default.nix
@@ -32,6 +32,7 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-do/pxm+Bo2c57ehg1cRlpax+UggSUMv8WSK30sXhHpo=";
   };
 
+  sourceRoot = "${finalAttrs.src.name}/packages/google-cloud-error-reporting";
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "protobuf" ];
