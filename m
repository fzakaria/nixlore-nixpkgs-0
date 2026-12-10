From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubectl-cnpg: 1.30.2 -> 1.31.0
Date: Thu, 10 Dec 2026 18:43:01 +0000
Message-ID: <600457.patch.831b26baa07e@nixpkgs.nixlore.dev>
In-Reply-To: <600457@nixpkgs.nixlore.dev>
References: <600457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600457/commits/831b26baa07ee8d8572fca30123e71d8a39e1978
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubectl-cnpg/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubectl-cnpg/package.nix b/pkgs/by-name/ku/kubectl-cnpg/package.nix
index f65334d4edc3..5096511d2d91 100644
--- a/pkgs/by-name/ku/kubectl-cnpg/package.nix
+++ b/pkgs/by-name/ku/kubectl-cnpg/package.nix
@@ -6,16 +6,16 @@
 
 buildGoModule (finalAttrs: {
   pname = "kubectl-cnpg";
-  version = "1.30.2";
+  version = "1.31.0";
 
   src = fetchFromGitHub {
     owner = "cloudnative-pg";
     repo = "cloudnative-pg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-9/LnPIrGD482YAFt6pevRAaZp5r/SW1pR2sNbmADX+U=";
+    hash = "sha256-28Xnq+a7RQGkmU2PvNOTqp8Hqksml6fTP5FRTASgIAs=";
   };
 
-  vendorHash = "sha256-Xd0FK69H2lww9oFrAHl/IcVZc5+BfIc51VLU2nzV2qk=";
+  vendorHash = "sha256-Ig19o0lgZC0CKdtUl0E0k/tyvlX5KQkfY6ZOEEgNJP0=";
 
   subPackages = [ "cmd/kubectl-cnpg" ];
 
