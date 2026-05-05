From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nagiosPlugins.manubulon-snmp-plugins: 2.1.0-unstable-2024-03-13 -> 0-unstable-2024-03-13
Date: Tue, 05 May 2026 09:19:19 +0000
Message-ID: <516797.patch.f2ece7236511@nixpkgs.nixlore.dev>
In-Reply-To: <516797@nixpkgs.nixlore.dev>
References: <516797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516797/commits/f2ece72365112067f91206f7cab625e9f652bda1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nagios-plugins/manubulon-snmp-plugins/default.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
index 1a9899745b88..7a1dbfe255bb 100644
--- a/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
+++ b/pkgs/servers/monitoring/nagios-plugins/manubulon-snmp-plugins/default.nix
@@ -9,7 +9,7 @@
 }:
 stdenv.mkDerivation rec {
   pname = "manubulon-snmp-plugins";
-  version = "2.1.0-unstable-2024-03-13";
+  version = "0-unstable-2024-03-13";
 
   src = fetchFromGitHub {
     owner = "SteScho";
