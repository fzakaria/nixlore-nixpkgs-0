From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyroscope: 2.4.1 -> 2.4.2
Date: Tue, 03 Nov 2026 18:36:08 +0000
Message-ID: <582784.patch.410f01ba2125@nixpkgs.nixlore.dev>
In-Reply-To: <582784@nixpkgs.nixlore.dev>
References: <582784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582784/commits/410f01ba2125c8d5fbf150b47e4ea4745341703a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyroscope/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyroscope/package.nix b/pkgs/by-name/py/pyroscope/package.nix
index 4f72c3c17e01..5bb98e797ad3 100644
--- a/pkgs/by-name/py/pyroscope/package.nix
+++ b/pkgs/by-name/py/pyroscope/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "pyroscope";
-  version = "2.4.1";
+  version = "2.4.2";
 
   src = fetchFromGitHub {
     owner = "grafana";
     repo = "pyroscope";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yPxQFNzJEC/WeP5bd3LDUQab9Te5B25K5LLaA8sjvYE=";
+    hash = "sha256-0UgIt+qZDegn2NxM+j/FI2eycJZo/OZ5zkG3YIvU+7A=";
   };
 
-  vendorHash = "sha256-tw0jrpCrZ9r4u238NnVJis6+Rbbq0TXBed2F4oKDxpo=";
+  vendorHash = "sha256-K3QwpwTK51CrN6spY5iD3yXd8EtQ8a0zkDPg3atrm8U=";
   proxyVendor = true;
 
   subPackages = [
