From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/48] px0: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:32 +0000
Message-ID: <571819.patch.ce4509c5f0a7@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/ce4509c5f0a70a6f9371e06f39c31bc360424965
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/px/px0/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/px/px0/package.nix b/pkgs/by-name/px/px0/package.nix
index 48f8959990c2..a8f45435b93b 100644
--- a/pkgs/by-name/px/px0/package.nix
+++ b/pkgs/by-name/px/px0/package.nix
@@ -19,7 +19,6 @@ buildGoModule (finalAttrs: {
   };
 
   __structuredAttrs = true;
-  strictDeps = true;
 
   vendorHash = "sha256-71+6I0u3en/Aw3PVMXx6dF+NQtCiE1T+kd7MENCKnlk=";
 
