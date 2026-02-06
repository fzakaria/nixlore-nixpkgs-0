From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] roundcubePlugins.*: set pname and version
Date: Fri, 06 Feb 2026 15:44:32 +0000
Message-ID: <487659.patch.ac921c23e58e@nixpkgs.nixlore.dev>
In-Reply-To: <487659@nixpkgs.nixlore.dev>
References: <487659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487659/commits/ac921c23e58e90c1cb1d762980b36f25d7043607
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/roundcube/plugins/roundcube-plugin.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/roundcube/plugins/roundcube-plugin.nix b/pkgs/servers/roundcube/plugins/roundcube-plugin.nix
index 404481c601f1..e5e5ed150f54 100644
--- a/pkgs/servers/roundcube/plugins/roundcube-plugin.nix
+++ b/pkgs/servers/roundcube/plugins/roundcube-plugin.nix
@@ -5,7 +5,7 @@
   src,
 }:
 
-runCommand "roundcube-plugin-${pname}-${version}" { } ''
+runCommand "roundcube-plugin-${pname}-${version}" { inherit pname version; } ''
   mkdir -p $out/plugins/
   cp -r ${src} $out/plugins/${pname}
 ''
