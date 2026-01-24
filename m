From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/netdata: use literalExpression on example of extraNdsudoPackages
Date: Sat, 24 Jan 2026 22:48:10 +0000
Message-ID: <483485.patch.4cd317856811@nixpkgs.nixlore.dev>
In-Reply-To: <483485@nixpkgs.nixlore.dev>
References: <483485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483485/commits/4cd317856811945da13e0897b4e47628ccb91102
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/netdata.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 6c53a3bb8315..77a3d94d861f 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -168,7 +168,7 @@ in
           `cfg.package` must be built with `withNdsudo = true`
           :::
         '';
-        example = ''
+        example = lib.literalExpression ''
           [
             pkgs.smartmontools
             pkgs.nvme-cli
