From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zitadel-tools: 0.5.0 -> 1.0.0
Date: Mon, 21 Sep 2026 18:47:16 +0000
Message-ID: <565624.patch.7bf744ea60d6@nixpkgs.nixlore.dev>
In-Reply-To: <565624@nixpkgs.nixlore.dev>
References: <565624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565624/commits/7bf744ea60d68f1c677e9fcbc3a40b17717844e5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zi/zitadel-tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/zi/zitadel-tools/package.nix b/pkgs/by-name/zi/zitadel-tools/package.nix
index d98c558c8dfd..85d95815162b 100644
--- a/pkgs/by-name/zi/zitadel-tools/package.nix
+++ b/pkgs/by-name/zi/zitadel-tools/package.nix
@@ -8,18 +8,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "zitadel-tools";
-  version = "0.5.0";
+  version = "1.0.0";
 
   src = fetchFromGitHub {
     owner = "zitadel";
     repo = "zitadel-tools";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-wtCBRsP0b7qPOQfYgvmgDT0t2zZHocokO5J8yLZcsgQ=";
+    hash = "sha256-0Wr+2zWcFDBsQgNRgbCHKyaLdWlldPNkXKo++yoy0KE=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
-  vendorHash = "sha256-ql5Qw5Va/wLBKsb9bCmPciuVrgORU8nndRkhjoJBIgs=";
+  vendorHash = "sha256-oqw0Cj+EdYGjNdg8ZazudU8iQXd5oSVrQ34ae1r7Kl4=";
 
   ldflags = [
     "-s"
