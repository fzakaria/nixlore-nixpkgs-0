From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] utils: init genSecretsReplacement
Date: Mon, 20 Apr 2026 17:59:07 +0000
Message-ID: <503858.rc3112664218@nixpkgs.nixlore.dev>
In-Reply-To: <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
References: <503858@nixpkgs.nixlore.dev> <503858.patch.14dc5d0eda7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503858#discussion_r3112664218
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
> @@ -232,127 +232,206 @@ let
> [...]
> -            }
> -            {
> -              ignored = "ignored attr";
> -              relevant = {
> -                secret = {
> -                  _secret = "/path/to/secret";
> -                };
> +      # Inputs

did we consider numbering the parameters in the docstrings as done in some of the other modules exposing functions?
