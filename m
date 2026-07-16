From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] backgroundremover: 0.4.4 -> 0.4.5
Date: Thu, 16 Jul 2026 10:47:48 +0000
Message-ID: <542529.patch.7505fadbd76b@nixpkgs.nixlore.dev>
In-Reply-To: <542529@nixpkgs.nixlore.dev>
References: <542529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542529/commits/7505fadbd76b43f26dfff3dbc66ffb82286ac08b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backgroundremover/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ba/backgroundremover/package.nix b/pkgs/by-name/ba/backgroundremover/package.nix
index a43c97fcd594..b6011b070365 100644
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
