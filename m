From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] nixos/olm: init; nixos/{olm,newt,pangolin,gerbil}: add documentation chapters
Date: Sat, 26 Jul 2025 16:46:49 +0000
Message-ID: <428592.rc2233097636@nixpkgs.nixlore.dev>
In-Reply-To: <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
References: <428592@nixpkgs.nixlore.dev> <428592.patch.cd287989d11d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428592#discussion_r2233097636
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/newt.nix b/nixos/modules/services/networking/newt.nix
> @@ -46,9 +46,13 @@ in
>          description = ''
>            Path to a file containing sensitive environment variables for Newt. See https://docs.fossorial.io/Newt/overview#cli-args
>            These will overwrite anything defined in the config.
> -          The file should contain environment-variable assignments like:
> +
> +          The file should contain environment variable assignments similar to the following:
> +
> +          ```

Markdown, nice!
