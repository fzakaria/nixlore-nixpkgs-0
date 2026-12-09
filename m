From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] golangci-lint: 2.15.0 -> 2.16.0
Date: Wed, 09 Dec 2026 17:11:55 +0000
Message-ID: <599933.patch.8c8505652388@nixpkgs.nixlore.dev>
In-Reply-To: <599933@nixpkgs.nixlore.dev>
References: <599933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599933/commits/8c85056523884c4628aa74fbb627dad9932d2a26
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/golangci/golangci-lint/compare/v2.15.0...v2.16.0

Changelog: https://github.com/golangci/golangci-lint/blob/v2.16.0/CHANGELOG.md
(cherry picked from commit 32f794220ea055ec817bc7f38b77c5add6416838)
---
 pkgs/by-name/go/golangci-lint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/golangci-lint/package.nix b/pkgs/by-name/go/golangci-lint/package.nix
index 9b74649161ca..605494e05b20 100644
--- a/pkgs/by-name/go/golangci-lint/package.nix
+++ b/pkgs/by-name/go/golangci-lint/package.nix
@@ -14,16 +14,16 @@
 
 buildGo127Module (finalAttrs: {
   pname = "golangci-lint";
-  version = "2.15.0";
+  version = "2.16.0";
 
   src = fetchFromGitHub {
     owner = "golangci";
     repo = "golangci-lint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m9PoJHescRuT9DiKsb6LL+lQlc7RKAWDiRyf8pNMffA=";
+    hash = "sha256-MV8BIrJuQ+mmWYJtqPtbE9uoAO6L2aWWUa3YtKSJMRs=";
   };
 
-  vendorHash = "sha256-gWbhZc/BJwuiwyTMaR1ShEBI1lo0bGLCXsdj5n91baw=";
+  vendorHash = "sha256-WOcX/P3RmGvyDFk7kNF/AcBGQSQRkE+CyCcqaFGNUgc=";
 
   subPackages = [ "cmd/golangci-lint" ];
 
