From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/tenstorrent: add meta.maintainers
Date: Sat, 11 Oct 2025 03:41:08 +0000
Message-ID: <450888.patch.52d2e894fdf3@nixpkgs.nixlore.dev>
In-Reply-To: <450888@nixpkgs.nixlore.dev>
References: <450888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450888/commits/52d2e894fdf3c54f533b7c9a4cc31abe32b270f4
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/tenstorrent.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/hardware/tenstorrent.nix b/nixos/modules/hardware/tenstorrent.nix
index 7c3fa2b92cb0..0faee3a232a3 100644
--- a/nixos/modules/hardware/tenstorrent.nix
+++ b/nixos/modules/hardware/tenstorrent.nix
@@ -26,4 +26,6 @@ in
     # TODO: add tt-smi to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444714 is merged
     # TODO: add tt-system-tools to environment.systemPackages once https://github.com/NixOS/nixpkgs/pull/444748 is merged
   };
+
+  meta.maintainers = with lib.maintainers; [ RossComputerGuy ];
 }
