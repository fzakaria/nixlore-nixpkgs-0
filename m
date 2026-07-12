From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lsplug: 7 -> 235c5386a85559bbc050508354f45f9fd8be50a9
Date: Sun, 12 Jul 2026 21:53:30 +0000
Message-ID: <541214.patch.36d54cc1ce3c@nixpkgs.nixlore.dev>
In-Reply-To: <541214@nixpkgs.nixlore.dev>
References: <541214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541214/commits/36d54cc1ce3c205e01ba9a815534379eb8710412
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ls/lsplug/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ls/lsplug/package.nix b/pkgs/by-name/ls/lsplug/package.nix
index 23ac2a7f9adc..6f5698f912c3 100644
--- a/pkgs/by-name/ls/lsplug/package.nix
+++ b/pkgs/by-name/ls/lsplug/package.nix
@@ -6,14 +6,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "lsplug";
-  version = "7";
+  version = "235c5386a85559bbc050508354f45f9fd8be50a9";
   pyproject = true;
 
   src = fetchFromSourcehut {
     owner = "~martijnbraam";
     repo = "lsplug";
     tag = finalAttrs.version;
-    hash = "sha256-eY9XNEdJfQREKroxsuPlv3CKqNX/XiMEnN8TdGYGa+g=";
+    hash = "sha256-L3McMLAjiuWbyXdaij5FZq5M7z+rP4RVzg83hBkxOWk=";
   };
 
   build-system = with python3Packages; [
