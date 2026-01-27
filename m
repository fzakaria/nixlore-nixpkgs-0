From: "Kynson Szetau" <46522440+Kynson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/coredns: Remove deprecated usage of PermissionsStartOnly
Date: Tue, 27 Jan 2026 06:36:54 +0000
Message-ID: <484291.patch.999cd9a88cf9@nixpkgs.nixlore.dev>
In-Reply-To: <484291@nixpkgs.nixlore.dev>
References: <484291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484291/commits/999cd9a88cf9d62126a4e3de0783da484dca04fc
X-GitHub-Login: Kynson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/coredns.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/coredns.nix b/nixos/modules/services/networking/coredns.nix
index 46202fa088f1..4cfa23649ec3 100644
--- a/nixos/modules/services/networking/coredns.nix
+++ b/nixos/modules/services/networking/coredns.nix
@@ -42,7 +42,6 @@ in
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
-        PermissionsStartOnly = true;
         LimitNPROC = 512;
         LimitNOFILE = 1048576;
         CapabilityBoundingSet = "cap_net_bind_service";
