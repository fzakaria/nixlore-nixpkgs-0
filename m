From: =?utf-8?q?Leon_Schwarz=C3=A4ugl?= <leon.schwarzaeugl@imba.oeaw.ac.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt: 0.83.0 -> 0.83.2
Date: Thu, 17 Jul 2025 07:22:55 +0000
Message-ID: <426020.patch.5871fe1e01b0@nixpkgs.nixlore.dev>
In-Reply-To: <426020@nixpkgs.nixlore.dev>
References: <426020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426020/commits/5871fe1e01b0152975e796e6c1133283ecd2f810
X-GitHub-Login: Swarsel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/terragrunt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt/package.nix b/pkgs/by-name/te/terragrunt/package.nix
index b63e2d477bdb..47afde20dcf4 100644
--- a/pkgs/by-name/te/terragrunt/package.nix
+++ b/pkgs/by-name/te/terragrunt/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "terragrunt";
-  version = "0.83.0";
+  version = "0.83.2";
 
   src = fetchFromGitHub {
     owner = "gruntwork-io";
     repo = "terragrunt";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AvBWcl1F4dVpXsoaJTWKAkWp5IbzFtKgiloUvVFgtDM=";
+    hash = "sha256-UkBwAhxvxZZT4594UzSmtHmnhxD0qIsy3alGM7I44IU=";
   };
 
   nativeBuildInputs = [
@@ -26,7 +26,7 @@ buildGoModule (finalAttrs: {
     make generate-mocks
   '';
 
-  vendorHash = "sha256-iSS19vUuXA6qqtZQbkJlXkTZtxikkypFdlmRwmM63+k=";
+  vendorHash = "sha256-M16lInb1TcR0o5bnpZ+KMcl3gKN2lDI080XDSmd7uvc=";
 
   doCheck = false;
 
