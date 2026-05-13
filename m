From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] akkuPackages.scheme-langserver: set `meta.mainProgram`
Date: Wed, 13 May 2026 13:00:39 +0000
Message-ID: <519788.patch.9a954f65d9bc@nixpkgs.nixlore.dev>
In-Reply-To: <519788@nixpkgs.nixlore.dev>
References: <519788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519788/commits/9a954f65d9bc7b25c8606e102701a52cd8a0fee5
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/akku/overrides.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/tools/package-management/akku/overrides.nix b/pkgs/tools/package-management/akku/overrides.nix
index 36e5e868b48c..2cdc55e53c86 100644
--- a/pkgs/tools/package-management/akku/overrides.nix
+++ b/pkgs/tools/package-management/akku/overrides.nix
@@ -84,6 +84,7 @@ in
       '';
     })
     skipTests
+    (pkg: old: { meta.mainProgram = "scheme-langserver"; })
   ];
 
   xyz-modem = joinOverrides [
