From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oci-cli: 3.95.1 -> 3.96.0
Date: Tue, 10 Nov 2026 05:31:07 +0000
Message-ID: <585924.patch.0007efccb104@nixpkgs.nixlore.dev>
In-Reply-To: <585924@nixpkgs.nixlore.dev>
References: <585924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585924/commits/0007efccb104777c9de1faef0fa05c564e6c9193
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/oci-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/oc/oci-cli/package.nix b/pkgs/by-name/oc/oci-cli/package.nix
index b669427b60ac..5a1dca267ef9 100644
--- a/pkgs/by-name/oc/oci-cli/package.nix
+++ b/pkgs/by-name/oc/oci-cli/package.nix
@@ -31,14 +31,14 @@ in
 
 py.pkgs.buildPythonApplication (finalAttrs: {
   pname = "oci-cli";
-  version = "3.95.1";
+  version = "3.96.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oracle";
     repo = "oci-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RLnC3SG7WLk7oT4nrj/T7C3xwh49Y77u8S9EjmfMh/0=";
+    hash = "sha256-JOs3CuLbiRXQa31co+nGnYE87cxlo0bW/wCpHuBsmhs=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
