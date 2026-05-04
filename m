From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/61] nixosTests.hostname: Fix
Date: Mon, 04 May 2026 20:33:43 +0000
Message-ID: <516623.patch.786d0f43741c@nixpkgs.nixlore.dev>
In-Reply-To: <516623@nixpkgs.nixlore.dev>
References: <516623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516623/commits/786d0f43741cb93ac586f04534e7d4580831dd93
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/hostname.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/tests/hostname.nix b/nixos/tests/hostname.nix
index 9c5917a58692..0e161bffc422 100644
--- a/nixos/tests/hostname.nix
+++ b/nixos/tests/hostname.nix
@@ -43,8 +43,6 @@ let
         ''
           start_all()
 
-          machine = ${hostName}
-
           machine.systemctl("start network-online.target")
           machine.wait_for_unit("network-online.target")
 
