From: "boogiewoogie" <27273554+boogiewoogit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Fix kanidmDomain description
Date: Sat, 27 Jun 2026 18:29:14 +0000
Message-ID: <536088.patch.9db3ff14b740@nixpkgs.nixlore.dev>
In-Reply-To: <536088@nixpkgs.nixlore.dev>
References: <536088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536088/commits/9db3ff14b7403a7a49b7a0d29db6222d95f39fe9
X-GitHub-Login: boogiewoogit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/security/vouch-proxy.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/nixos/modules/services/security/vouch-proxy.nix b/nixos/modules/services/security/vouch-proxy.nix
index 2cb9f4ca4711..74a005657aca 100644
--- a/nixos/modules/services/security/vouch-proxy.nix
+++ b/nixos/modules/services/security/vouch-proxy.nix
@@ -29,8 +29,7 @@ in
       default = null;
       type = lib.types.nullOr lib.types.str;
       description = ''
-        If kanidm is used as an oauth2 provider, this should be set to the domain kanidm manages. From this setting, `settings.oauth.auth_url`, `settings.oauth.token_url` and `settings.oauth.user_info_url` are set accordingly.
-        Note that in kanidm,`settings.oauth.user_info_url` is different for every client, so this needs to be set if kanidm is used, so every vouch-proxy instance gets the correct url.
+        If kanidm is used as an oauth2 provider, this can be set to the domain kanidm manages. From this setting, `settings.oauth.auth_url`, `settings.oauth.token_url` and `settings.oauth.user_info_url` are set accordingly for every client.
       '';
     };
 
