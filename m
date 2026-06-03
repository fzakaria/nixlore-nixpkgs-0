From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Wed, 03 Jun 2026 06:26:36 +0000
Message-ID: <513785.rc3346372256@nixpkgs.nixlore.dev>
In-Reply-To: <513785.rc3345783766@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.rc3345783766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3346372256
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -751,14 +769,20 @@ in
>            // lib.optionalAttrs (cfg.initialAdminPassword != null) {
>              KC_BOOTSTRAP_ADMIN_USERNAME = "admin";
>              KC_BOOTSTRAP_ADMIN_PASSWORD = cfg.initialAdminPassword;
> +          }
> +          // lib.optionalAttrs (cfg.vault != null) {

Done
