From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/ifstate: cleanup initrd-wireguard test
Date: Tue, 02 Dec 2025 22:31:32 +0000
Message-ID: <467295.patch.e840353107f1@nixpkgs.nixlore.dev>
In-Reply-To: <467295@nixpkgs.nixlore.dev>
References: <467295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467295/commits/e840353107f1c7c34a61299f3c003b72cea733b1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a0b463b32c57fe7dd77630d20a9f11ff79bf839)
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
