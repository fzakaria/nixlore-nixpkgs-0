From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/cosmic: add cosmic-osk package
Date: Sun, 27 Sep 2026 09:32:33 +0000
Message-ID: <567401.patch.2ea482be58d1@nixpkgs.nixlore.dev>
In-Reply-To: <567401@nixpkgs.nixlore.dev>
References: <567401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567401/commits/2ea482be58d13f352e1efb826263a7c1ab819678
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/desktop-managers/cosmic.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/desktop-managers/cosmic.nix b/nixos/modules/services/desktop-managers/cosmic.nix
index 33ec1613c7f4..7e559a170b9e 100644
--- a/nixos/modules/services/desktop-managers/cosmic.nix
+++ b/nixos/modules/services/desktop-managers/cosmic.nix
@@ -85,6 +85,7 @@ in
           cosmic-edit
           cosmic-icons
           cosmic-monitor
+          cosmic-osk
           cosmic-player
           cosmic-randr
           cosmic-reader
