From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/gerrit: Set ProtectSystem to strict
Date: Sat, 01 Aug 2026 21:54:42 +0000
Message-ID: <548234.patch.bd9f9eb651de@nixpkgs.nixlore.dev>
In-Reply-To: <548234@nixpkgs.nixlore.dev>
References: <548234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548234/commits/bd9f9eb651de5322b2bcb608f979a15e9e862dc1
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#ProtectSystem=

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 nixos/modules/services/web-apps/gerrit.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/gerrit.nix b/nixos/modules/services/web-apps/gerrit.nix
index 92464bb49a75..8295eb03bfc7 100644
--- a/nixos/modules/services/web-apps/gerrit.nix
+++ b/nixos/modules/services/web-apps/gerrit.nix
@@ -246,7 +246,7 @@ in
         ProtectKernelModules = true;
         ProtectKernelTunables = true;
         ProtectProc = "invisible";
-        ProtectSystem = "full";
+        ProtectSystem = "strict";
         RestrictAddressFamilies = [
           "AF_UNIX"
           "AF_INET"
