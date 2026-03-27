From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Fri, 27 Mar 2026 12:15:01 +0000
Message-ID: <503858.rc3000659430@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3000659430
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -352,7 +352,136 @@ let
> [...]
> +              relevant = {
> +                secret = {
> +                  _secret = "/path/to/secret";
> +                };
> +              };
> +            }
> +          ];
> +        } "/path/to/output.json"

from a currying perspective, might it not be nicer for the attrset to come after the output path? i presume the content might change no less often than the path
