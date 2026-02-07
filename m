From: "Josef Hofer" <josef.hofer@1und1.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] helm-schema-gen: 0.23.2 -> 0.23.3
Date: Sat, 07 Feb 2026 12:40:38 +0000
Message-ID: <487946.patch.fc5a23429c44@nixpkgs.nixlore.dev>
In-Reply-To: <487946@nixpkgs.nixlore.dev>
References: <487946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487946/commits/fc5a23429c44b3f57e15283d75f2eda1a5765f65
X-GitHub-Login: ojsef39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dadav/helm-schema/compare/0.23.2...0.23.3

Changelog: https://github.com/dadav/helm-schema/releases/tag/0.23.3
---
 pkgs/by-name/he/helm-schema-gen/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/helm-schema-gen/package.nix b/pkgs/by-name/he/helm-schema-gen/package.nix
index 698e6fdf2790..d5be052a88cd 100644
--- a/pkgs/by-name/he/helm-schema-gen/package.nix
+++ b/pkgs/by-name/he/helm-schema-gen/package.nix
@@ -7,16 +7,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "helm-schema-gen";
-  version = "0.23.2";
+  version = "0.23.3";
 
   src = fetchFromGitHub {
     owner = "dadav";
     repo = "helm-schema";
     tag = "${finalAttrs.version}";
-    hash = "sha256-stOu9UOp+QvMifYdXMoet2DWSAEsJYQzgfdVJH1i+L0=";
+    hash = "sha256-1vz+42RfBAmlmecVKRWyIUXaPRbJhYTh/tXQ5Mtyir4=";
   };
 
-  vendorHash = "sha256-I05Pe9dkhj28YxUFVsVw1DKMG4pqyYI1VF1E/Hbv1Es=";
+  vendorHash = "sha256-jbK+XD5CbjMQJUJCcKbNN8LhYuhuy+Z3XcCmgiYw25Y=";
 
   subPackages = [ "cmd/helm-schema" ];
 
