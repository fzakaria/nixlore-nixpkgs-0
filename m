From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] fetchSwiftPMDeps: add to the top-level
Date: Sun, 30 Aug 2026 03:43:26 +0000
Message-ID: <557896.patch.5c0c26530761@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/5c0c26530761be71c11d4d55a2a2d099b4013537
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 25139ddc4fcd..06d11d13177f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4105,6 +4105,7 @@ with pkgs;
   swiftPackages = recurseIntoAttrs (callPackage ../development/compilers/swift { });
   swiftPackages_ng = recurseIntoAttrs (callPackage ./swift-packages.nix { });
   inherit (swiftPackages_ng)
+    fetchSwiftPMDeps
     sourcekit-lsp
     swift
     swift-corelibs-libdispatch
