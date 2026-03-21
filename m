From: "nicoo" <nicoo@debian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs: Add missing aliases pulumi-kubernetes, pulumiverse-talos
Date: Sat, 21 Mar 2026 15:33:48 +0000
Message-ID: <501973.patch.3da498c518ea@nixpkgs.nixlore.dev>
In-Reply-To: <501973@nixpkgs.nixlore.dev>
References: <501973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501973/commits/3da498c518ea4917dd5cf0166444162e015b8071
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6af457d153f5..91e3fa92ccda 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13011,10 +13011,14 @@ self: super: with self; {
 
   pulumi-hcloud = pkgs.pulumiPackages.pulumi-hcloud.sdks.python;
 
+  pulumi-kubernetes = pkgs.pulumiPackages.pulumi-kubernetes.sdks.python;
+
   pulumi-linode = pkgs.pulumiPackages.pulumi-linode.sdks.python;
 
   pulumi-random = pkgs.pulumiPackages.pulumi-random.sdks.python;
 
+  pulumiverse-talos = pkgs.pulumiPackages.pulumiverse-talos.sdks.python;
+
   pure-cdb = callPackage ../development/python-modules/pure-cdb { };
 
   pure-eval = callPackage ../development/python-modules/pure-eval { };
