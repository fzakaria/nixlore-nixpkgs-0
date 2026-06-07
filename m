From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] lux: add miniharinn as maintainer
Date: Sun, 07 Jun 2026 13:24:58 +0000
Message-ID: <529131.patch.03d61995115c@nixpkgs.nixlore.dev>
In-Reply-To: <529131@nixpkgs.nixlore.dev>
References: <529131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529131/commits/03d61995115c8d6f162cd8c6b504c9fde1733bf1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lu/lux/package.nix b/pkgs/by-name/lu/lux/package.nix
index bcc0750d3916..764ada05b847 100644
--- a/pkgs/by-name/lu/lux/package.nix
+++ b/pkgs/by-name/lu/lux/package.nix
@@ -40,5 +40,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/iawia002/lux/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "lux";
+    maintainers = with lib.maintainers; [ miniharinn ];
   };
 })
