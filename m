From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/redmine: PrivateIPC
Date: Sat, 22 Aug 2026 00:27:32 +0000
Message-ID: <555256.patch.009b44547db7@nixpkgs.nixlore.dev>
In-Reply-To: <555256@nixpkgs.nixlore.dev>
References: <555256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555256/commits/009b44547db75df90c08a58b4b5ccd8edd97a179
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/misc/redmine.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
index 8780daeada09..6ded0f7e8861 100644
--- a/nixos/modules/services/misc/redmine.nix
+++ b/nixos/modules/services/misc/redmine.nix
@@ -470,6 +470,7 @@ in
         MountAPIVFS = true;
         NoNewPrivileges = true;
         PrivateDevices = true;
+        PrivateIPC = true;
         PrivateMounts = true;
         PrivatePid = true;
         PrivateTmp = true;
