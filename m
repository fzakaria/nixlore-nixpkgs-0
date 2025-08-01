From: "Jason Yundt" <jason@jasonyundt.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vkquake: add meta.license
Date: Fri, 01 Aug 2025 14:53:40 +0000
Message-ID: <430142.patch.9016830251e1@nixpkgs.nixlore.dev>
In-Reply-To: <430142@nixpkgs.nixlore.dev>
References: <430142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430142/commits/9016830251e15dd71d621acd1e17e2b6e8615ee6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Source: <https://github.com/Novum/vkQuake/blob/d5ec19e23da7b77bcb83131dada307f112a08b1c/Quake/quakever.h#L1-L19>

Related to #43716.

(cherry picked from commit 6f7b843d437131dd9bcf1660f748803d560c5906)
---
 pkgs/games/quakespasm/vulkan.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/quakespasm/vulkan.nix b/pkgs/games/quakespasm/vulkan.nix
index 9a1e130ad500..d2e5d519952c 100644
--- a/pkgs/games/quakespasm/vulkan.nix
+++ b/pkgs/games/quakespasm/vulkan.nix
@@ -112,5 +112,6 @@ stdenv.mkDerivation (finalAttrs: {
       ylh
     ];
     mainProgram = "vkquake";
+    license = lib.licenses.gpl2Plus;
   };
 })
