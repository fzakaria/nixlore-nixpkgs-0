From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cosmic: add `/share/cosmic-themes` to pathsToLink
Date: Tue, 30 Sep 2025 20:48:32 +0000
Message-ID: <447578.patch.d205b6564563@nixpkgs.nixlore.dev>
In-Reply-To: <447578@nixpkgs.nixlore.dev>
References: <447578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447578/commits/d205b6564563fdbe58db2c48a8249c62beff2506
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 9404f32e2534..342e1d7e3d5a 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -73,6 +73,7 @@ in
       "/share/backgrounds"
       "/share/cosmic"
       "/share/cosmic-layouts"
+      "/share/cosmic-themes"
     ];
     environment.systemPackages = utils.removePackagesByName (
       corePkgs
