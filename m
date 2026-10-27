From: "Andrea Ciceri" <andrea@ciceri.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dump1090-fa: remove PrivateNetwork
Date: Tue, 27 Oct 2026 20:56:53 +0000
Message-ID: <579790.patch.50b664579417@nixpkgs.nixlore.dev>
In-Reply-To: <579790@nixpkgs.nixlore.dev>
References: <579790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579790/commits/50b6645794177bdad2c0c3c224bbd2bf4b25154e
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/dump1090-fa.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/misc/dump1090-fa.nix b/nixos/modules/services/misc/dump1090-fa.nix
index 91f60f2d1d1f..afaa63fef6c8 100644
--- a/nixos/modules/services/misc/dump1090-fa.nix
+++ b/nixos/modules/services/misc/dump1090-fa.nix
@@ -42,7 +42,6 @@ in
         RuntimeDirectory = "dump1090-fa";
         WorkingDirectory = "%t/dump1090-fa";
         RuntimeDirectoryMode = 755;
-        PrivateNetwork = true;
         LockPersonality = true;
         MemoryDenyWriteExecute = true;
         NoNewPrivileges = true;
