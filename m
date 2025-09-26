From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mycelium: update keyFile description
Date: Fri, 26 Sep 2025 17:37:47 +0000
Message-ID: <446413.patch.867309259677@nixpkgs.nixlore.dev>
In-Reply-To: <446413@nixpkgs.nixlore.dev>
References: <446413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446413/commits/867309259677997bb028fa5da92872ba76d8d625
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Our location isn't the default location anymore, but makes more sense in
the NixOS module case.
---
 nixos/modules/services/networking/mycelium.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/mycelium.nix b/nixos/modules/services/networking/mycelium.nix
index 1574db67fd8a..4fb1040c0fad 100644
--- a/nixos/modules/services/networking/mycelium.nix
+++ b/nixos/modules/services/networking/mycelium.nix
@@ -30,7 +30,7 @@ in
       default = null;
       description = ''
         Optional path to a file containing the mycelium key material.
-        If unset, the default location (`/var/lib/mycelium/key.bin`) will be used.
+        If unset, the location `/var/lib/mycelium/key.bin` will be used.
         If no key exist at this location, it will be generated on startup.
       '';
     };
