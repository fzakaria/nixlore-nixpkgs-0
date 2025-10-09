From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viber: 23.2.0.3 -> 24.9.0.3
Date: Thu, 09 Oct 2025 06:08:26 +0000
Message-ID: <438633.rc2415663733@nixpkgs.nixlore.dev>
In-Reply-To: <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
References: <438633@nixpkgs.nixlore.dev> <438633.patch.9ace3eeb030f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438633#discussion_r2415663733
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
> @@ -1,151 +1,196 @@
> [...]
>      done
>  
> -    # qt.conf is not working, so override everything using environment variables
> -    wrapProgram $out/opt/viber/Viber \
> +    mkdir -p $out/bin
> +  ''
> +  # qt.conf is not working, so override everything using environment variables
> +  + ''

Not only is splitting comments like this is not related to the update (which makes this PR harder to review), but I also think it looks less readable, especially since they don't require any conditions. I kindly ask you to revert this.
