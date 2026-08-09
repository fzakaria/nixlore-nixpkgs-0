From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/profiles/bashless: remove `logrotate` restriction
Date: Sun, 09 Aug 2026 10:43:33 +0000
Message-ID: <550738.patch.2688b89c4992@nixpkgs.nixlore.dev>
In-Reply-To: <550738@nixpkgs.nixlore.dev>
References: <550738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550738/commits/2688b89c499203729f9647a8fca06564e2fb5656
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/profiles/bashless.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/profiles/bashless.nix b/nixos/modules/profiles/bashless.nix
index 20f2f7256f07..0d8c8cdcc7ca 100644
--- a/nixos/modules/profiles/bashless.nix
+++ b/nixos/modules/profiles/bashless.nix
@@ -31,8 +31,6 @@
   # Relies on bash scripts
   powerManagement.enable = lib.mkDefault false;
   users.manageLingering = lib.mkDefault false;
-  # Relies on the gzip command which depends on bash
-  services.logrotate.enable = lib.mkDefault false;
   # The resize helper pulls in bash
   services.lvm.resizeHelper.enable = false;
 
