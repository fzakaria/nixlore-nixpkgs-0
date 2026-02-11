From: "ilkecan" <ilkecan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] socalabs-wavetable: init at 1.0.23
Date: Wed, 11 Feb 2026 16:57:11 +0000
Message-ID: <478112.rc2794411599@nixpkgs.nixlore.dev>
In-Reply-To: <478112.rc2794399759@nixpkgs.nixlore.dev>
References: <478112@nixpkgs.nixlore.dev> <478112.rc2794399759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478112#discussion_r2794411599
X-GitHub-Login: ilkecan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/socalabs-wavetable/package.nix b/pkgs/by-name/so/socalabs-wavetable/package.nix
> @@ -0,0 +1,153 @@
> [...]
> +  libX11,
> +  libXcomposite,
> +  libXcursor,
> +  libXinerama,
> +  libXrandr,
> +  libXtst,
> +  libXdmcp,
> +  libXext,

`nixpkgs-review` doesn't even displays the failure since this is an evaluation error I guess.
