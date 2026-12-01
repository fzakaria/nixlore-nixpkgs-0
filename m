From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vultr-cli: 3.11.0 -> 3.12.0
Date: Tue, 01 Dec 2026 20:33:17 +0000
Message-ID: <596249.patch.72698cabfaef@nixpkgs.nixlore.dev>
In-Reply-To: <596249@nixpkgs.nixlore.dev>
References: <596249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596249/commits/72698cabfaefbdf37798c8ee761376533f414243
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vultr-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vultr-cli/package.nix b/pkgs/by-name/vu/vultr-cli/package.nix
index 0c83965f6a14..6ed7939d3390 100644
--- a/pkgs/by-name/vu/vultr-cli/package.nix
+++ b/pkgs/by-name/vu/vultr-cli/package.nix
@@ -8,16 +8,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "vultr-cli";
-  version = "3.11.0";
+  version = "3.12.0";
 
   src = fetchFromGitHub {
     owner = "vultr";
     repo = "vultr-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-uHH8Rx7zxmOvW+KWycffvZDu2AoX8geqWzDlGuntPx0=";
+    hash = "sha256-Vib4dsUWfCOYY4dpCiWF9l/v325NzPMMbj9T8ox07PI=";
   };
 
-  vendorHash = "sha256-NXNFbSk62B4DfaQCc6S3k2CqT6kJE0DGxZzDWMbeBxU=";
+  vendorHash = "sha256-QqcdpVK+F8OqGsB1gg3/rwe9ipe9uqbH8IWJ+MkORbw=";
 
   nativeBuildInputs = [ installShellFiles ];
 
