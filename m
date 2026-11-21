From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/matrix-synapse: remove verify key for matrix.org
Date: Sat, 21 Nov 2026 15:53:30 +0000
Message-ID: <591067.rc4653478794@nixpkgs.nixlore.dev>
In-Reply-To: <591067.rc4653397658@nixpkgs.nixlore.dev>
References: <591067@nixpkgs.nixlore.dev> <591067.rc4653397658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591067#discussion_r4653478794
X-GitHub-Login: mweinelt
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

https://github.com/matrix-org/synapse/pull/5374/changes#diff-25ee83df21a1c53c11d4c571e561ef7630ea3e097dfa462d1e849b3ecea36654R38-R42 :thinking:
