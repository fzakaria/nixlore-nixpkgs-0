From: "gaelj" <gaelj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crowdsec-blocklist-import: init at 3.7.1
Date: Mon, 02 Feb 2026 23:31:40 +0000
Message-ID: <486054.rc2756462480@nixpkgs.nixlore.dev>
In-Reply-To: <486054.rc2754297082@nixpkgs.nixlore.dev>
References: <486054@nixpkgs.nixlore.dev> <486054.rc2754297082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486054#discussion_r2756462480
X-GitHub-Login: gaelj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix b/pkgs/by-name/cr/crowdsec-blocklist-import/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  };
> +
> +  runtimeDeps = [
> +    curl
> +    coreutils
> +    gnugrep
> +    gawk
> +  ];

I tried `resholve` but as far as I can see, it needs to user `rec` instead of `finalAttrs: ` and requires a `solution` attribute set which looks like a lot of boilerplate, compared to setting `runtimeDeps`. Is it worthwhile ? Any implmentation suggestions for `solution` ?
