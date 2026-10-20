From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/56] nixos/fluxer: init module
Date: Tue, 20 Oct 2026 15:31:00 +0000
Message-ID: <574069.rc4326847024@nixpkgs.nixlore.dev>
In-Reply-To: <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev> <574069.patch.537ca37b29cd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069#discussion_r4326847024
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/fluxer/default.nix b/nixos/modules/services/networking/fluxer/default.nix
> @@ -0,0 +1,799 @@
> [...]
> +    aux = {
> +      nats = {
> +        enable = lib.mkEnableOption "Nats for use with fluxer";
> +        authTokenBcrypt = mkOption {
> +          description = ''
> +            The access token for nats, in bcrypt format. Use `nats server passwd` to generate.
> +
> +            Set `config.fluxer.settings.nats.auth_token.file` to a file containing the clear-text

config -> services
