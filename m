From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/52] bundlewrap: switch to python3Packages set from python3.pkgs
Date: Mon, 27 Apr 2026 22:09:42 +0000
Message-ID: <514227.patch.3dea220d8b0d@nixpkgs.nixlore.dev>
In-Reply-To: <514227@nixpkgs.nixlore.dev>
References: <514227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514227/commits/3dea220d8b0d0309b8155f7c4667361a24a846bb
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index afdf1acdbd0c..7da61d7e27ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5448,7 +5448,7 @@ with pkgs;
   libbpf = callPackage ../os-specific/linux/libbpf { };
   libbpf_0 = callPackage ../os-specific/linux/libbpf/0.x.nix { };
 
-  bundlewrap = with python3.pkgs; toPythonApplication bundlewrap;
+  bundlewrap = with python3Packages; toPythonApplication bundlewrap;
 
   # Wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
