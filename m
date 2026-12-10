From: "Heitor Augusto" <44377258+HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/cosmic: add cosmic-theme-bundles
Date: Thu, 10 Dec 2026 18:19:49 +0000
Message-ID: <600449.patch.523685056975@nixpkgs.nixlore.dev>
In-Reply-To: <600449@nixpkgs.nixlore.dev>
References: <600449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600449/commits/52368505697553f4fee0722f9055681561eff6b1
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210181949.9f26xLoHI9l84WKpFmVjmcXtvKXzi3mxpI6XAmXOiLU@z>

Also link /share/icons as cosmic-theme-bundles has some icons
---
 nixos/modules/services/desktop-managers/cosmic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index cab8cfb9fd4a..f5efb937646c 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -77,6 +77,7 @@ in
       "/share/cosmic"
       "/share/cosmic-layouts"
       "/share/cosmic-themes"
+      "/share/icons"
     ];
     environment.systemPackages = utils.removePackagesByName (
       corePkgs
@@ -94,6 +95,7 @@ in
           cosmic-reader
           cosmic-screenshot
           cosmic-term
+          cosmic-theme-bundles
           cosmic-viewer
           cosmic-wallpapers
           cosmic-sound-theme
