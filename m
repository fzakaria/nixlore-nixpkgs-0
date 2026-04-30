From: "Julius Foitzik" <info@accountr.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/step-ca: add flag to enable debug logging
Date: Thu, 30 Apr 2026 14:25:02 +0000
Message-ID: <515081.patch.7e7874d9f916@nixpkgs.nixlore.dev>
In-Reply-To: <515081@nixpkgs.nixlore.dev>
References: <515081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515081/commits/7e7874d9f916f1918cbe30c5ea16d078c7376f82
X-GitHub-Login: daemonfire300
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allow to conventiently enable debug logs (https://smallstep.com/docs/step-ca/configuration/#environment-variables) via service module.
---
 nixos/modules/services/security/step-ca.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/step-ca.nix b/nixos/modules/services/security/step-ca.nix
index 7888a6e416b5..8f79a3492f2a 100644
--- a/nixos/modules/services/security/step-ca.nix
+++ b/nixos/modules/services/security/step-ca.nix
@@ -22,7 +22,7 @@ in
         example = true;
         description = ''
           Sets the environment variable to run step-ca with debug logging by adding `STEPDEBUG = "1"` to
-          {option}`systemd.step-ca.environment`.
+          {option}`systemd.services.step-ca.environment`.
         '';
       };
       address = lib.mkOption {
