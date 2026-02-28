From: "phaer" <phaer@phaer.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tailscale-auth: drop phaer from maintainers
Date: Sat, 28 Feb 2026 11:06:56 +0000
Message-ID: <495164.patch.f08a65336523@nixpkgs.nixlore.dev>
In-Reply-To: <495164@nixpkgs.nixlore.dev>
References: <495164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495164/commits/f08a6533652345f19281106e2626c154e1cf0ac0
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/tailscale-auth.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/tailscale-auth.nix b/nixos/modules/services/networking/tailscale-auth.nix
index b9657ff4bc16..01c97e59b587 100644
--- a/nixos/modules/services/networking/tailscale-auth.nix
+++ b/nixos/modules/services/networking/tailscale-auth.nix
@@ -116,6 +116,5 @@ in
 
   meta.maintainers = with maintainers; [
     dan-theriault
-    phaer
   ];
 }
