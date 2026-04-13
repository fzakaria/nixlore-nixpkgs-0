From: "Jacek Galowicz" <jacek@galowicz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] nixosTests.hostname: Fix
Date: Mon, 13 Apr 2026 16:18:16 +0000
Message-ID: <509615.patch.786d0f43741c@nixpkgs.nixlore.dev>
In-Reply-To: <509615@nixpkgs.nixlore.dev>
References: <509615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509615/commits/786d0f43741cb93ac586f04534e7d4580831dd93
X-GitHub-Login: tfc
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
 
