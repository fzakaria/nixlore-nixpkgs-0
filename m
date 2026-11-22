From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sun, 22 Nov 2026 15:53:03 +0000
Message-ID: <591067.rc4658814249@nixpkgs.nixlore.dev>
In-Reply-To: <591067.rc4653397658@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev> <591067.rc4653397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#discussion_r4658814249
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/matrix/synapse.nix b/nixos/modules/services/matrix/synapse.nix
> @@ -1169,9 +1169,10 @@ in
>                    );
>                    default = [
>                      {
> +                      # https://matrix.org/_matrix/key/v2/server
>                        server_name = "matrix.org";
>                        verify_keys = {
> -                        "ed25519:auto" = "Noi6WqcDj0QmPxCNQqgezwTlBKrfqehY1u2FyWP9uYw";
> +                        "ed25519:a_RXGa" = "l8Hft5qXKn1vfHrg3p4+W8gELQVo8N13JkluMfmn2sQ";

> I think we should just mimick the default config:

Agreed.

> WDYT about adding nixos.org as an alternative homeserver for key lookups

Works for me.
