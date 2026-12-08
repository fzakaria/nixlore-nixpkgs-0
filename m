From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dstask: 1.0.1 -> 1.1.0
Date: Tue, 08 Dec 2026 02:16:20 +0000
Message-ID: <599052.patch.d8322232c31e@nixpkgs.nixlore.dev>
In-Reply-To: <599052@nixpkgs.nixlore.dev>
References: <599052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599052/commits/d8322232c31eb13bf3e56211e768caa99a918c6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ds/dstask/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
index c852bc13cd1c..549c9bc6fa6f 100644
--- a/pkgs/by-name/ds/dstask/package.nix
+++ b/pkgs/by-name/ds/dstask/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dstask";
-  version = "1.0.1";
+  version = "1.1.0";
 
   nativeBuildInputs = [
     installShellFiles
@@ -18,15 +18,15 @@ buildGoModule (finalAttrs: {
     owner = "naggie";
     repo = "dstask";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-/SXQz+HDkKWGrIArqEjti93mo6Els9haitV0FfWfVTQ=";
+    sha256 = "sha256-1r1r3c9o4q2TwPcCZL6yg0kaAcoGnE2MTJqpoSPrZXs=";
   };
 
-  # Set vendorHash to "sha256-HSqAbxkkjuMulFymeqApWr/JZ+a7OUTu5EYLGPL/j2U=" because dstask vendors its dependencies (meaning
+  # Set vendorHash to "sha256-bGqnBBOpBl3JOMzV1zh+wpqNStFP4q+dvMdfmUFi99s=" because dstask vendors its dependencies (meaning
   # that third party dependencies are stored in the repository).
   #
   # Ref <https://github.com/NixOS/nixpkgs/pull/87383#issuecomment-633204382>
   # and <https://github.com/NixOS/nixpkgs/blob/d4226e3a4b5fcf988027147164e86665d382bbfa/pkgs/development/go-modules/generic/default.nix#L18>
-  vendorHash = "sha256-HSqAbxkkjuMulFymeqApWr/JZ+a7OUTu5EYLGPL/j2U=";
+  vendorHash = "sha256-bGqnBBOpBl3JOMzV1zh+wpqNStFP4q+dvMdfmUFi99s=";
 
   doCheck = false;
 
