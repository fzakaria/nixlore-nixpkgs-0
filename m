From: "Luc Perkins" <lucperkins@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] upbound, upbound-main: fix meta.changelog
Date: Wed, 29 Apr 2026 19:35:50 +0000
Message-ID: <514824.patch.2567619783a4@nixpkgs.nixlore.dev>
In-Reply-To: <514824@nixpkgs.nixlore.dev>
References: <514824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514824/commits/2567619783a4565784a4d091ed8e1ae8efb6de36
X-GitHub-Login: lucperkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/up/upbound/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/up/upbound/package.nix b/pkgs/by-name/up/upbound/package.nix
index caa377efe0f3..fac1636a88fc 100644
--- a/pkgs/by-name/up/upbound/package.nix
+++ b/pkgs/by-name/up/upbound/package.nix
@@ -72,7 +72,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "CLI for interacting with Upbound Cloud, Upbound Enterprise, and Universal Crossplane (UXP)";
-    changelog = "https://docs.upbound.io/reference/cli/rel-notes/#whats-changed";
+    changelog = "https://docs.upbound.io/reference/release-notes/up-cli";
     homepage = "https://upbound.io";
     license = lib.licenses.unfree;
     maintainers = with lib.maintainers; [
