From: "Fernando Rodrigues" <alpha@sigmasquadron.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xen: 4.19.3-unstable-2025-07-09 -> 4.19.3
Date: Wed, 06 Aug 2025 03:54:55 +0000
Message-ID: <431344.patch.6b445c19c412@nixpkgs.nixlore.dev>
In-Reply-To: <431344@nixpkgs.nixlore.dev>
References: <431344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431344/commits/6b445c19c41203c268d8354e0a811b880a5e8236
X-GitHub-Login: SigmaSquadron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

4.19.3 has been released properly, so we don't need to track an unstable commit.

Signed-off-by: Fernando Rodrigues <alpha@sigmasquadron.net>
---
 pkgs/by-name/xe/xen/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xe/xen/package.nix b/pkgs/by-name/xe/xen/package.nix
index bca3296d68db..d09f0fc9fbd3 100644
--- a/pkgs/by-name/xe/xen/package.nix
+++ b/pkgs/by-name/xe/xen/package.nix
@@ -5,8 +5,7 @@
 
 buildXenPackage.override { inherit python3Packages; } {
   pname = "xen";
-  version = "4.19.3-unstable-2025-07-09";
-  upstreamVersion = "4.19.3-pre";
-  rev = "b026848daf3cca7a4e1d234c8a3b91ebed270e65";
-  hash = "sha256-ThlKeS8SgrcXJvwSIQIE+GvSd5WmTskw+S9JowwFVHg=";
+  version = "4.19.3";
+  rev = "077419f04a3125c58dcf9724c954f98d1e927392";
+  hash = "sha256-e9aPLgzNVxUn7WnLbBHwFIN02DAObfA24VjiqdiP+jA=";
 }
