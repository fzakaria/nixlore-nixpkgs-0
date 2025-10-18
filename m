From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] nixos/sshguard: add missing documentation reference to unit
Date: Sat, 18 Oct 2025 17:39:47 +0000
Message-ID: <453278.patch.6aeabb1df9f8@nixpkgs.nixlore.dev>
In-Reply-To: <453278@nixpkgs.nixlore.dev>
References: <453278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453278/commits/6aeabb1df9f871a4af572def160cf9b565a0d3a8
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/sshguard.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/security/sshguard.nix b/nixos/modules/services/security/sshguard.nix
index 49d27ad61eb6..09c00d08d73d 100644
--- a/nixos/modules/services/security/sshguard.nix
+++ b/nixos/modules/services/security/sshguard.nix
@@ -165,7 +165,10 @@ in
           ${pkgs.ipset}/bin/ipset -quiet destroy sshguard6
         '';
 
-      unitConfig.Documentation = "man:sshguard(8)";
+      documentation = [
+        "man:sshguard(8)"
+        "man:sshguard-setup(8)"
+      ];
 
       serviceConfig = {
         Type = "simple";
