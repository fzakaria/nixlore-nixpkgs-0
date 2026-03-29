From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/syncthing: remove removed option example
Date: Sun, 29 Mar 2026 18:11:31 +0000
Message-ID: <504770.patch.94f193cf8c28@nixpkgs.nixlore.dev>
In-Reply-To: <504770@nixpkgs.nixlore.dev>
References: <504770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504770/commits/94f193cf8c2897c81f490170c008b2785b9c58d9
X-GitHub-Login: LucasFA
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The devices.<name>.addresses option was removed in PR #233386
---
 nixos/modules/services/networking/syncthing.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
index a230d0f56ad7..3b14f9216221 100644
--- a/nixos/modules/services/networking/syncthing.nix
+++ b/nixos/modules/services/networking/syncthing.nix
@@ -475,7 +475,6 @@ in
               example = {
                 bigbox = {
                   id = "7CFNTQM-IMTJBHJ-3UWRDIU-ZGQJFR6-VCXZ3NB-XUH3KZO-N52ITXR-LAIYUAU";
-                  addresses = [ "tcp://192.168.0.10:51820" ];
                 };
               };
               type = types.attrsOf (
