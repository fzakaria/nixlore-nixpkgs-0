From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqldef: 3.11.29 -> 3.11.30
Date: Tue, 17 Nov 2026 08:13:22 +0000
Message-ID: <589383.patch.ddd231891891@nixpkgs.nixlore.dev>
In-Reply-To: <589383@nixpkgs.nixlore.dev>
References: <589383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589383/commits/ddd23189189172e08f8cc470e7ce464c159871c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqldef/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sq/sqldef/package.nix b/pkgs/by-name/sq/sqldef/package.nix
index 20de510ca5c7..f151e533d93b 100644
--- a/pkgs/by-name/sq/sqldef/package.nix
+++ b/pkgs/by-name/sq/sqldef/package.nix
@@ -6,18 +6,18 @@
 
 buildGoModule (finalAttrs: {
   pname = "sqldef";
-  version = "3.11.29";
+  version = "3.11.30";
 
   src = fetchFromGitHub {
     owner = "sqldef";
     repo = "sqldef";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-vgAVU0wKhkSsvoS+E+HFi7lE4B98u7gcQbeHl8TMTFY=";
+    hash = "sha256-jTIo9lZgCCZhoGU+HofovXSKUPlrehvLnboa4abU/8s=";
   };
 
   proxyVendor = true;
 
-  vendorHash = "sha256-43npuT7Vq5xou+TlCEjkvpVxeNEmQc0WmLP8HK4CzF0=";
+  vendorHash = "sha256-fTUaUDFY/Y6x5yhWfvyZLL4WWnuIuxdQdAQ9KZ3RAZQ=";
 
   ldflags = [
     "-s"
