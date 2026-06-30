From: "dr3y" <sveske_juice@tuta.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/unifi: open for admin portal when openFirewall is on
Date: Tue, 30 Jun 2026 15:34:51 +0000
Message-ID: <537103.patch.3c1c4d68ee78@nixpkgs.nixlore.dev>
In-Reply-To: <537103@nixpkgs.nixlore.dev>
References: <537103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537103/commits/3c1c4d68ee787938eb329c3a8009775c2629bdcd
X-GitHub-Login: Sveske-Juice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index ff489fe5db92..efc9dd819646 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -134,6 +134,7 @@ in
       allowedTCPPorts = [
         8080 # Port for UAP to inform controller.
         8880 # Port for HTTP portal redirect, if guest portal is enabled.
+        8443 # Port for HTTPS admin ui.
         8843 # Port for HTTPS portal redirect, ditto.
         6789 # Port for UniFi mobile speed test.
       ];
