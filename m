From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] discourse.plugins.discourse-ldap-auth: fix plugin name
Date: Wed, 05 Nov 2025 07:35:37 +0000
Message-ID: <458750.patch.53df0208ba8e@nixpkgs.nixlore.dev>
In-Reply-To: <458750@nixpkgs.nixlore.dev>
References: <458750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458750/commits/53df0208ba8e371f00a2aac07045ecfb08d3f8dc
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 392c7197695885408659a4a46c40e2c43a6e4a20)
---
 .../web-apps/discourse/plugins/discourse-ldap-auth/default.nix   | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-ldap-auth/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-ldap-auth/default.nix
index 898806d4b8f0..c93a3e115878 100644
--- a/pkgs/servers/web-apps/discourse/plugins/discourse-ldap-auth/default.nix
+++ b/pkgs/servers/web-apps/discourse/plugins/discourse-ldap-auth/default.nix
@@ -7,6 +7,7 @@
 mkDiscoursePlugin {
   name = "discourse-ldap-auth";
   bundlerEnvArgs.gemdir = ./.;
+  pluginName = "ldap";
   src = fetchFromGitHub {
     owner = "jonmbake";
     repo = "discourse-ldap-auth";
