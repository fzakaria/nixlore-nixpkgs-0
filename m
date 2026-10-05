From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbox: 4.7.1 -> 4.7.3
Date: Mon, 05 Oct 2026 02:54:25 +0000
Message-ID: <570360.patch.7ff689dc6536@nixpkgs.nixlore.dev>
In-Reply-To: <570360@nixpkgs.nixlore.dev>
References: <570360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570360/commits/7ff689dc6536ccb01ad1ef915348e565dceb9ca3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netbox/package.nix b/pkgs/by-name/ne/netbox/package.nix
index 8239843cd53c..aa9dfe149bec 100644
--- a/pkgs/by-name/ne/netbox/package.nix
+++ b/pkgs/by-name/ne/netbox/package.nix
@@ -20,14 +20,14 @@ py.pkgs.buildPythonApplication (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "netbox";
-  version = "4.7.1";
+  version = "4.7.3";
   pyproject = false;
 
   src = fetchFromGitHub {
     owner = "netbox-community";
     repo = "netbox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6IJrDD+1yBv15cbJwZOLkwiAlGZH2zRC+a/CG79C10Y=";
+    hash = "sha256-t/Ch4BNLrO3YhZo7BCY2xy3ArHrHh3qsH5d0o3SvRBc=";
   };
 
   patches = [
