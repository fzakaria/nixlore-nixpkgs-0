From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/52] openttd-nml: remove explicit strictDeps
Date: Fri, 18 Sep 2026 16:32:35 +0000
Message-ID: <564645.patch.bdc1d803205b@nixpkgs.nixlore.dev>
In-Reply-To: <564645@nixpkgs.nixlore.dev>
References: <564645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564645/commits/bdc1d803205b702b6bcf9371fd224a49086260c3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openttd-nml/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/op/openttd-nml/package.nix b/pkgs/by-name/op/openttd-nml/package.nix
index e1113bbec3ef..6d8d61d8f7cc 100644
--- a/pkgs/by-name/op/openttd-nml/package.nix
+++ b/pkgs/by-name/op/openttd-nml/package.nix
@@ -11,7 +11,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   pyproject = true;
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   src = fetchFromGitHub {
     owner = "OpenTTD";
