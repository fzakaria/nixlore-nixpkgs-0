From: "jdelStrother" <jdelStrother@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove-references-to: Fix sanitizing headers when filenames have spaces in
Date: Thu, 31 Jul 2025 17:44:04 +0000
Message-ID: <429882.rc2246015747@nixpkgs.nixlore.dev>
In-Reply-To: <429882.rc2245979399@nixpkgs.nixlore.dev>
References: <429882@nixpkgs.nixlore.dev> <429882.rc2245979399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429882#discussion_r2246015747
X-GitHub-Login: jdelStrother
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/remove-references-to/remove-references-to.sh b/pkgs/build-support/remove-references-to/remove-references-to.sh
> @@ -32,6 +32,6 @@ done
>  
>  for region in "${regions[@]}"; do
>      for hook in "${fixupHooks[@]}"; do
> -        eval "$hook" "$region"
> +        "$hook" "$region"
>      done

I'll try changing it. Might take a little while, my little laptop is busy building the whole world.
