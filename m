From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 3.11.26 -> 3.11.27
Date: Sat, 24 Oct 2026 13:04:36 +0000
Message-ID: <578318.patch.bc8d59964b3c@nixpkgs.nixlore.dev>
In-Reply-To: <578318@nixpkgs.nixlore.dev>
References: <578318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578318/commits/bc8d59964b3c4053a1414b957d4270062d7dabb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index b535c383590a..9adf91eb0302 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqldef";
-  version = "3.11.26";
+  version = "3.11.27";
 
   src = fetchFromGitHub {
     owner = "sqldef";
     repo = "sqldef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nTfsr6ff+P789Ea96/x7Mp8mqvdiHy3c5EY4BEqneTI=";
+    hash = "sha256-VZtmbtrLzsH1mSNSoscQpwqRR1E3Aqa5nZW9nExtD8Y=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-3HdFRXLkUj+JHbDThKOqfDtFRWkYhPGzWr17zmJ9fWU=";
+  vendorHash = "sha256-43npuT7Vq5xou+TlCEjkvpVxeNEmQc0WmLP8HK4CzF0=";
 
   ldflags = [
     "-s"
