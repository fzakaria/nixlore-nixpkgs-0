From: "Ayush Thoren" <ayushthoren@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] backgroundremover: 0.4.4 -> 0.4.5
Date: Mon, 03 Aug 2026 17:42:32 +0000
Message-ID: <548883.patch.3bb82de07223@nixpkgs.nixlore.dev>
In-Reply-To: <548883@nixpkgs.nixlore.dev>
References: <548883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548883/commits/3bb82de07223e6611d225a55fd9e8fe7381e7adf
X-GitHub-Login: ayushthoren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backgroundremover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index 0dc8dd7b8409..85734924c7c5 100644
--- a/pkgs/by-name/ba/backgroundremover/package.nix
+++ b/pkgs/by-name/ba/backgroundremover/package.nix
@@ -12,7 +12,7 @@ let
   p = python3.pkgs;
   self = p.buildPythonApplication rec {
     pname = "backgroundremover";
-    version = "0.4.4";
+    version = "0.4.5";
     pyproject = true;
 
     build-system = [
@@ -23,7 +23,7 @@ let
       owner = "nadermx";
       repo = "backgroundremover";
       tag = "v${version}";
-      hash = "sha256-S6irFkNw+5HHr3ziMRxaeg3QoXWe1qqf10CGTTHKpb4=";
+      hash = "sha256-PFOMuYgYP0ADts5XJCXl0ikSAWS16ruPScaF8DJaaVU=";
     };
 
     models = runCommand "background-remover-models" { } ''
