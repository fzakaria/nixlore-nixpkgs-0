From: "Julien Moutinho" <julm+ngipkgs@sourcephile.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tor: do not change the default of SystemCallErrorNumber=
Date: Tue, 20 Jan 2026 16:47:22 +0000
Message-ID: <482005.patch.49dc4455a628@nixpkgs.nixlore.dev>
In-Reply-To: <482005@nixpkgs.nixlore.dev>
References: <482005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482005/commits/49dc4455a6289d15871abfa05080c8df92a34013
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No reason to do so.
---
 nixos/modules/services/security/tor.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/security/tor.nix b/nixos/modules/services/security/tor.nix
index 53a79984a38d..359745b4060d 100644
--- a/nixos/modules/services/security/tor.nix
+++ b/nixos/modules/services/security/tor.nix
@@ -1497,7 +1497,6 @@ in
           "~@timer"
         ];
         SystemCallArchitectures = "native";
-        SystemCallErrorNumber = "EPERM";
       };
     };
 
