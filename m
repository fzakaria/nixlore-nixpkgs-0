From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.avwx-engine: 1.9.9 -> 1.9.10
Date: Sat, 24 Oct 2026 16:48:25 +0000
Message-ID: <578382.patch.ed7ccac1bb7a@nixpkgs.nixlore.dev>
In-Reply-To: <578382@nixpkgs.nixlore.dev>
References: <578382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578382/commits/ed7ccac1bb7a3d1a29948d411b71af10d258862f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/avwx-rest/avwx-engine/compare/1.9.9...1.9.10

Changelog: https://github.com/avwx-rest/avwx-engine/blob/1.9.10/changelog.md
---
 pkgs/development/python-modules/avwx-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avwx-engine/default.nix b/pkgs/development/python-modules/avwx-engine/default.nix
index c086805c625d..f1a1893ac39b 100644
--- a/pkgs/development/python-modules/avwx-engine/default.nix
+++ b/pkgs/development/python-modules/avwx-engine/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "avwx-engine";
-  version = "1.9.9";
+  version = "1.9.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avwx-rest";
     repo = "avwx-engine";
     tag = finalAttrs.version;
-    hash = "sha256-sTcOCfDNshLVgpkFgj0VgiKO6zMh6dOhuTq1VRrJtns=";
+    hash = "sha256-NkyZZVsw3hrsAkbHDYryCNYv+3Vg+1UanYymzUY/k+M=";
   };
 
   build-system = [ hatchling ];
