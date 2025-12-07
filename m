From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/cosmic: add package `cosmic-reader`
Date: Sun, 07 Dec 2025 16:10:41 +0000
Message-ID: <468715.patch.0e2b2b906d5b@nixpkgs.nixlore.dev>
In-Reply-To: <468715@nixpkgs.nixlore.dev>
References: <468715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468715/commits/0e2b2b906d5b2c7ad58c9aa51607952debbdd1da
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `cosmic-reader` package is now being tested. Therefore, it is safe
to include it by default.
---
 nixos/modules/services/desktop-managers/cosmic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 4a3e6982b933..26b185cc7742 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -86,6 +86,7 @@ in
           cosmic-icons
           cosmic-player
           cosmic-randr
+          cosmic-reader
           cosmic-screenshot
           cosmic-term
           cosmic-wallpapers
