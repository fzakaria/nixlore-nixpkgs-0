From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kata-runtime: enable structuredAttrs
Date: Tue, 01 Dec 2026 08:36:23 +0000
Message-ID: <596012.patch.76fb1333f76a@nixpkgs.nixlore.dev>
In-Reply-To: <596012@nixpkgs.nixlore.dev>
References: <596012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596012/commits/76fb1333f76a549800a534d3f4d7c2bb7dd351c1
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/kata-runtime/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ka/kata-runtime/package.nix b/pkgs/by-name/ka/kata-runtime/package.nix
index 04498d216120..144fbc2cac55 100644
--- a/pkgs/by-name/ka/kata-runtime/package.nix
+++ b/pkgs/by-name/ka/kata-runtime/package.nix
@@ -89,6 +89,8 @@ buildGoModule rec {
     };
   };
 
+  __structuredAttrs = true;
+
   meta = {
     description = "Lightweight Virtual Machines like containers that provide the workload isolation and security of VMs";
     homepage = "https://github.com/kata-containers/kata-containers";
