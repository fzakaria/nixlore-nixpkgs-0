From: "azahi" <azat@bahawi.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/portmaster: add azahi to maintainers
Date: Sat, 31 Oct 2026 19:33:26 +0000
Message-ID: <581504.patch.fd5a6889d2b8@nixpkgs.nixlore.dev>
In-Reply-To: <581504@nixpkgs.nixlore.dev>
References: <581504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581504/commits/fd5a6889d2b86d2ac5866a526444c23176e0e754
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/portmaster.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/portmaster.nix b/nixos/modules/services/networking/portmaster.nix
index ef729845cb59..94ff7e50e612 100644
--- a/nixos/modules/services/networking/portmaster.nix
+++ b/nixos/modules/services/networking/portmaster.nix
@@ -946,6 +946,7 @@ in
     doc = ./portmaster.md;
     maintainers = with lib.maintainers; [
       WitteShadovv
+      azahi
       nyabinary
     ];
   };
