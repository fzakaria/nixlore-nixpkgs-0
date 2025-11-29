From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ifstate: cleanup initrd-wireguard test
Date: Sat, 29 Nov 2025 11:41:35 +0000
Message-ID: <466240.patch.3a0b463b32c5@nixpkgs.nixlore.dev>
In-Reply-To: <466240@nixpkgs.nixlore.dev>
References: <466240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466240/commits/3a0b463b32c57fe7dd77630d20a9f11ff79bf839
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/ifstate/initrd-wireguard.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/tests/ifstate/initrd-wireguard.nix b/nixos/tests/ifstate/initrd-wireguard.nix
index 7fe99a5a2646..9fe2fb1c3be1 100644
--- a/nixos/tests/ifstate/initrd-wireguard.nix
+++ b/nixos/tests/ifstate/initrd-wireguard.nix
@@ -73,9 +73,6 @@ in
                 wgPeerId = 2;
               }
               // {
-                package = pkgs.ifstate.override {
-                  withConfigValidation = false;
-                };
                 allowIfstateToDrasticlyIncreaseInitrdSize = true;
               };
           };
