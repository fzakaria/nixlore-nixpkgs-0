From: "Kirottu" <Kirottu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/keycloak: Add option for configuring a vault
Date: Sun, 31 May 2026 07:06:14 +0000
Message-ID: <513785.rc3329842695@nixpkgs.nixlore.dev>
In-Reply-To: <513785.rc3230570683@nixpkgs.nixlore.dev>
References: <513785@nixpkgs.nixlore.dev> <513785.rc3230570683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513785#discussion_r3329842695
X-GitHub-Login: Kirottu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/keycloak.nix b/nixos/modules/services/web-apps/keycloak.nix
> @@ -148,6 +148,20 @@ in
> [...]
> +        description = ''
> +          Secrets that will available to Keycloak inside the file vault.
> +          The `keycloak` user must have read access to the secret files.
> +
> +          See [Keycloak documentation](https://www.keycloak.org/server/vault) for more info.
> +        '';
> +        example = {
> +          master_smtpPassword = "/var/lib/secrets/smtpPassword";

Done.
