From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kaput-cli: 2.6.0 -> 2.7.0
Date: Tue, 08 Sep 2026 12:03:48 +0000
Message-ID: <561234.patch.b8d5dbb65056@nixpkgs.nixlore.dev>
In-Reply-To: <561234@nixpkgs.nixlore.dev>
References: <561234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561234/commits/b8d5dbb6505651d2e5f21605225aecfb697363f8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kaput-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ka/kaput-cli/package.nix b/pkgs/by-name/ka/kaput-cli/package.nix
index 8f3e2547439a..538bbc46fa6a 100644
--- a/pkgs/by-name/ka/kaput-cli/package.nix
+++ b/pkgs/by-name/ka/kaput-cli/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kaput-cli";
-  version = "2.6.0";
+  version = "2.7.0";
 
   src = fetchFromGitHub {
     owner = "davidchalifoux";
     repo = "kaput-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-N+vdK9DpooPEtXVUNZtmbdjVSpN5ddYggb4FsrvyCwU=";
+    hash = "sha256-dDDwupYg+JiK7fS/9lxw/qV9/JEv5WeKS+2lwzDBPcE=";
   };
 
-  cargoHash = "sha256-bz7K3eWv9i50k5nXBb9k8IZ+xPIz4PSomp6K2LDSH78=";
+  cargoHash = "sha256-+CxIeNioN3JfINXkb3gMgyEJyCVPwbinIEr1S0IoSOk=";
 
   env = {
     OPENSSL_NO_VENDOR = 1;
