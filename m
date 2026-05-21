From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix formatting?
Date: Thu, 21 May 2026 12:08:57 +0000
Message-ID: <522633.patch.5dab5a3fdefc@nixpkgs.nixlore.dev>
In-Reply-To: <522633@nixpkgs.nixlore.dev>
References: <522633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522633/commits/5dab5a3fdefc1d83dcc3749ec89ef5e1473f38da
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/garage.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-servers/garage.nix b/nixos/modules/services/web-servers/garage.nix
index 030c817b5035..6891431839f4 100644
--- a/nixos/modules/services/web-servers/garage.nix
+++ b/nixos/modules/services/web-servers/garage.nix
@@ -157,8 +157,8 @@ in
         in
         {
           ExecStart = "${cfg.package}/bin/garage server"
-            + lib.optionalString cfg.singleNode " --single-node"
-            + lib.optionalString cfg.defaultBucket " --default-bucket";
+          + lib.optionalString cfg.singleNode " --single-node"
+          + lib.optionalString cfg.defaultBucket " --default-bucket";
 
           StateDirectory = lib.mkIf isDefaultStateDirectory "garage";
           DynamicUser = lib.mkDefault true;
