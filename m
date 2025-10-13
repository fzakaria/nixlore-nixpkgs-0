From: "lucaato" <lucaato@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/forgejo: add age setting to automatic dump
Date: Mon, 13 Oct 2025 08:43:32 +0000
Message-ID: <450761.rc2425588059@nixpkgs.nixlore.dev>
In-Reply-To: <450761.rc2422630949@nixpkgs.nixlore.dev>
References: <450761@nixpkgs.nixlore.dev> <450761.rc2422630949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450761#discussion_r2425588059
X-GitHub-Login: lucaato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/forgejo.nix b/nixos/modules/services/misc/forgejo.nix
> @@ -285,6 +285,19 @@ in
>            description = "Filename to be used for the dump. If `null` a default name is chosen by forgejo.";
>            example = "forgejo-dump";
>          };
> +
> +        age = mkOption {
> +          type = types.str;
> +          default = "1w";

Yes, I'll update the pr and set the default to 4 weeks
