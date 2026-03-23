From: "TuotHash" <78159339+TuotHash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update Description to current options
Date: Mon, 23 Mar 2026 12:35:53 +0000
Message-ID: <502581.patch.518db10ff8e6@nixpkgs.nixlore.dev>
In-Reply-To: <502581@nixpkgs.nixlore.dev>
References: <502581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502581/commits/518db10ff8e63483c4d1c7071776cc0b41bf876a
X-GitHub-Login: TuotHash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was services.invidious.settings.domain
Now services.invidious.domain
Under services.invidious.nginx.enable Description
---
 nixos/modules/services/web-apps/invidious.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/invidious.nix b/nixos/modules/services/web-apps/invidious.nix
index 6293f69acbc3..4fd2c1939fcb 100644
--- a/nixos/modules/services/web-apps/invidious.nix
+++ b/nixos/modules/services/web-apps/invidious.nix
@@ -440,8 +440,8 @@ in
       description = ''
         Whether to configure nginx as a reverse proxy for Invidious.
 
-        It serves it under the domain specified in {option}`services.invidious.settings.domain` with enabled TLS and ACME.
-        Further configuration can be done through {option}`services.nginx.virtualHosts.''${config.services.invidious.settings.domain}.*`,
+        It serves it under the domain specified in {option}`services.invidious.domain` with enabled TLS and ACME.
+        Further configuration can be done through {option}`services.nginx.virtualHosts.''${config.services.invidious.domain}.*`,
         which can also be used to disable AMCE and TLS.
       '';
     };
