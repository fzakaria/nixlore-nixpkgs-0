From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steel-language-server: init at 0-unstable-2026-01-15
Date: Sat, 25 Oct 2025 12:08:04 +0000
Message-ID: <452978.rc2462742387@nixpkgs.nixlore.dev>
In-Reply-To: <452978.rc2441099722@nixpkgs.nixlore.dev>
References: <452978@nixpkgs.nixlore.dev> <452978.rc2441099722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452978#discussion_r2462742387
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/steel-language-server/package.nix b/pkgs/by-name/st/steel-language-server/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    "--package"
> +    "steel-language-server"
> +  ];
> +
> +  doCheck = false;
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/steel-language-server --set-default STEEL_HOME "${steel}/lib/steel"

I don't think so
