From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openshift: 4.19.0-202505210330 -> 4.22.0-202605222050
Date: Sun, 10 May 2026 15:57:50 +0000
Message-ID: <518735.patch.5de636e8d65c@nixpkgs.nixlore.dev>
In-Reply-To: <518735@nixpkgs.nixlore.dev>
References: <518735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518735/commits/5de636e8d65c8071622e764a4e6e2a59ea15bfa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openshift/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/openshift/package.nix b/pkgs/by-name/op/openshift/package.nix
index ec71cef12a5e..f57fac7dd087 100644
--- a/pkgs/by-name/op/openshift/package.nix
+++ b/pkgs/by-name/op/openshift/package.nix
@@ -11,14 +11,14 @@
 
 buildGoModule (finalAttrs: {
   pname = "openshift";
-  version = "4.19.0-202505210330";
+  version = "4.22.0-202605222050";
   gitCommit = "8f1c8b5";
 
   src = fetchFromGitHub {
     owner = "openshift";
     repo = "oc";
     tag = "openshift-clients-${finalAttrs.version}";
-    hash = "sha256-EIsK73zSozqBOFZalURNcamk5FRDusUEhXtup60c2zQ=";
+    hash = "sha256-WUFeRRKymdOJfbFhut9nGAvMCI1OsanYGKCioEZSOng=";
   };
 
   vendorHash = null;
