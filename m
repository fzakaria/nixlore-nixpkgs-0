From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] install-nothing: 0.3.0 -> 0.5.0
Date: Sun, 08 Mar 2026 01:28:33 +0000
Message-ID: <497758.patch.e48a1f9b1da9@nixpkgs.nixlore.dev>
In-Reply-To: <497758@nixpkgs.nixlore.dev>
References: <497758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497758/commits/e48a1f9b1da9923ff72a3b16e15140618795fe71
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/install-nothing/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/in/install-nothing/package.nix b/pkgs/by-name/in/install-nothing/package.nix
index 501e15e5bc08..f36b9f6368d9 100644
--- a/pkgs/by-name/in/install-nothing/package.nix
+++ b/pkgs/by-name/in/install-nothing/package.nix
@@ -8,18 +8,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "install-nothing";
-  version = "0.3.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "buyukakyuz";
     repo = "install-nothing";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Raz6TJ7MqOi4bQE6nN7JJVCVlGZ9v7OZRfaeL+UMx2A=";
+    hash = "sha256-ULTB17wNa8IaQbeK0EeQOsSwtMn2PdLOmfrd0fiVeCM=";
   };
 
-  cargoHash = "sha256-jNjAzMrRUT3MdD7OMfCB0+dKRGPQsT9kBIweTOhJCOc=";
+  cargoHash = "sha256-iERbRcbFG2RbsTxyvwwgl92trbNo6DjJu9UK75Co15c=";
 
-  doInstallCheck = true;
+  doInstallCheck = false; # https://github.com/buyukakyuz/install-nothing/issues/20
   nativeInstallCheckInputs = [ versionCheckHook ];
 
   passthru.updateScript = nix-update-script { };
