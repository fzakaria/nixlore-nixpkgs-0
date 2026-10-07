From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qmk: remove redundant strictDeps
Date: Wed, 07 Oct 2026 18:13:19 +0000
Message-ID: <571453.patch.f22bd453d876@nixpkgs.nixlore.dev>
In-Reply-To: <571453@nixpkgs.nixlore.dev>
References: <571453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571453/commits/f22bd453d876c50f6c076f4addee243332fcaafb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication already sets this.
---
 pkgs/by-name/qm/qmk/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/qm/qmk/package.nix b/pkgs/by-name/qm/qmk/package.nix
index 07ce3589c831..bd78dbf345f9 100644
--- a/pkgs/by-name/qm/qmk/package.nix
+++ b/pkgs/by-name/qm/qmk/package.nix
@@ -24,7 +24,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   build-system = with python3Packages; [
     setuptools
