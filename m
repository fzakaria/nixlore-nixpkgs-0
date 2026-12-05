From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hetzner-kube: enable structuredAttrs
Date: Sat, 05 Dec 2026 16:37:22 +0000
Message-ID: <598011.patch.8a54ea147613@nixpkgs.nixlore.dev>
In-Reply-To: <598011@nixpkgs.nixlore.dev>
References: <598011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598011/commits/8a54ea1476134ed02ac3493ef6e4b60bbe2ff1a4
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hetzner-kube/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/he/hetzner-kube/package.nix b/pkgs/by-name/he/hetzner-kube/package.nix
index 4d0560c3dd00..22450389efc8 100644
--- a/pkgs/by-name/he/hetzner-kube/package.nix
+++ b/pkgs/by-name/he/hetzner-kube/package.nix
@@ -44,6 +44,8 @@ buildGoModule (finalAttrs: {
     installShellCompletion --bash hetzner-kube
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     description = "CLI tool for provisioning Kubernetes clusters on Hetzner Cloud";
     mainProgram = "hetzner-kube";
