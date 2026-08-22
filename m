From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/murmur: PrivatePIDs
Date: Sat, 22 Aug 2026 00:06:36 +0000
Message-ID: <555242.patch.a1ec3ab9c957@nixpkgs.nixlore.dev>
In-Reply-To: <555242@nixpkgs.nixlore.dev>
References: <555242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555242/commits/a1ec3ab9c9570b3ef9a0ece84ce875d4f32174ee
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/networking/murmur.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/murmur.nix b/nixos/modules/services/networking/murmur.nix
index c4988576c234..b48b4c1b6095 100644
--- a/nixos/modules/services/networking/murmur.nix
+++ b/nixos/modules/services/networking/murmur.nix
@@ -380,6 +380,7 @@ in
         NoNewPrivileges = true;
         PrivateDevices = true;
         PrivateMounts = true;
+        PrivatePIDs = true;
         PrivateTmp = true;
         PrivateUsers = true;
         ProcSubset = "pid";
