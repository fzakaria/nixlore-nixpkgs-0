From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cloud-hypervisor: add adamcstephens as maintainer
Date: Fri, 20 Nov 2026 14:18:23 +0000
Message-ID: <590877.patch.854298cbe3ce@nixpkgs.nixlore.dev>
In-Reply-To: <590877@nixpkgs.nixlore.dev>
References: <590877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590877/commits/854298cbe3ce12fc5255f76f8ca40eac82cfbcff
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cloud-hypervisor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/cl/cloud-hypervisor/package.nix b/pkgs/by-name/cl/cloud-hypervisor/package.nix
index 24bb6254f2b9..4339f0917f51 100644
--- a/pkgs/by-name/cl/cloud-hypervisor/package.nix
+++ b/pkgs/by-name/cl/cloud-hypervisor/package.nix
@@ -76,6 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       qyliss
       phip1611
+      adamcstephens
     ];
     platforms = [
       "aarch64-linux"
