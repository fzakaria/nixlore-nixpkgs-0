From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pretix.plugins.passbook: 1.14.1 -> 1.14.2
Date: Fri, 04 Dec 2026 12:40:13 +0000
Message-ID: <597483.patch.d41e35fa87e6@nixpkgs.nixlore.dev>
In-Reply-To: <597483@nixpkgs.nixlore.dev>
References: <597483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597483/commits/d41e35fa87e69b6d3d021c70601a1ec10564128c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eb46b97a20c549921d136bf2768d7e836f96ede4)
---
 pkgs/by-name/pr/pretix/plugins/passbook/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/passbook/package.nix b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
index 8cf87c5c4549..3f402fb0f731 100644
--- a/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/passbook/package.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-passbook";
-  version = "1.14.1";
+  version = "1.14.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-passbook";
     rev = "v${version}";
-    hash = "sha256-cTXgDr845TGMGWr9bSaFvRPQ0GynXn3CVnZxcf96orc=";
+    hash = "sha256-x0gRQu/3eQFsgxAxeHyHT0Qc925p6ycq+TcHbxwbHyo=";
   };
 
   patches = [
