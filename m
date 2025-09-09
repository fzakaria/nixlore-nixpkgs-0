From: "Harish Rajagopal" <harish.rajagopals@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/crowdsec: Enable module
Date: Tue, 09 Sep 2025 22:20:41 +0000
Message-ID: <441602.patch.5651a8722f37@nixpkgs.nixlore.dev>
In-Reply-To: <441602@nixpkgs.nixlore.dev>
References: <441602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441602/commits/5651a8722f37ef555d6bebc40acbcf127e34c907
X-GitHub-Login: rharish101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 42147814225b..04edceb457a4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1446,6 +1446,7 @@
   ./services/security/certmgr.nix
   ./services/security/cfssl.nix
   ./services/security/clamav.nix
+  ./services/security/crowdsec.nix
   ./services/security/e-imzo.nix
   ./services/security/endlessh-go.nix
   ./services/security/endlessh.nix
