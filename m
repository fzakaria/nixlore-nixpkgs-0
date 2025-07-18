From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] atuin: add myself as maintainer
Date: Fri, 18 Jul 2025 12:43:32 +0000
Message-ID: <426364.patch.ea1d022ab9fd@nixpkgs.nixlore.dev>
In-Reply-To: <426364@nixpkgs.nixlore.dev>
References: <426364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426364/commits/ea1d022ab9fddf5c057a0d3ae3a9782e018c1769
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atuin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index bf01919a04d5..5f86322a5837 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -70,6 +70,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       SuperSandro2000
       sciencentistguy
       _0x4A6F
+      rvdp
     ];
     mainProgram = "atuin";
   };
