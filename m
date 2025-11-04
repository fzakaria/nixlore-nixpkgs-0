From: "netpleb" <netpleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] unifi: remove redundant java arg
Date: Tue, 04 Nov 2025 00:44:21 +0000
Message-ID: <458297.patch.c409a3be045d@nixpkgs.nixlore.dev>
In-Reply-To: <458297@nixpkgs.nixlore.dev>
References: <458297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458297/commits/c409a3be045d0a330d81d716265adc06a057d2db
X-GitHub-Login: netpleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/unifi.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 50f8f844188a..61d07f0309f3 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -12,7 +12,6 @@ let
   cmd = lib.escapeShellArgs (
     [
       "@${cfg.jrePackage}/bin/java"
-      "java"
       "--add-opens=java.base/java.lang=ALL-UNNAMED"
       "--add-opens=java.base/java.time=ALL-UNNAMED"
       "--add-opens=java.base/sun.security.util=ALL-UNNAMED"
