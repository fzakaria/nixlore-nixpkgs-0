From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ghostunnel: add the modular service test to passthru.tests
Date: Wed, 25 Nov 2026 18:29:25 +0000
Message-ID: <593212.patch.8c95cd04d41f@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/8c95cd04d41fabdef82cf3c6b9578978cc7a20a3
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I maintain all three: package, NixOS module, and I participate in the
modular services project, so I'm ok with requiring this.

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 pkgs/by-name/gh/ghostunnel/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gh/ghostunnel/package.nix b/pkgs/by-name/gh/ghostunnel/package.nix
index 4ba21d359ce3..453aca6a4c44 100644
--- a/pkgs/by-name/gh/ghostunnel/package.nix
+++ b/pkgs/by-name/gh/ghostunnel/package.nix
@@ -33,6 +33,7 @@ buildGo127Module (finalAttrs: {
 
   passthru.tests = {
     nixos = nixosTests.ghostunnel;
+    nixos-modular = nixosTests.ghostunnel-modular;
     podman = nixosTests.podman-tls-ghostunnel;
   };
 
