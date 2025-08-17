From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] invoiceplane: 1.6.2 -> 1.6.3
Date: Sun, 17 Aug 2025 08:31:05 +0000
Message-ID: <431713.rc2280783430@nixpkgs.nixlore.dev>
In-Reply-To: <431713.rc2267418154@nixpkgs.nixlore.dev>
References: <431713@nixpkgs.nixlore.dev> <431713.rc2267418154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431713#discussion_r2280783430
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/invoiceplane/package.nix b/pkgs/by-name/in/invoiceplane/package.nix
> @@ -49,12 +48,9 @@ php.buildComposerProject2 (finalAttrs: {
> [...]
>    offlineCache = fetchYarnDeps {
>      inherit (finalAttrs) src patches;
> -    hash = "sha256-qAm4HnZwfwfjv7LqG+skmFLTHCSJKWH8iRDWFFebXEs=";
> +    hash = "sha256-0fPdxOIeQBTulPUxHtaQylm4jevQTONSN1bChqbGbGs=";
>    };
>  
> -  # Upstream composer.json file is missing the name, description and license fields
> -  composerStrictValidation = false;

Thanks, fixed
