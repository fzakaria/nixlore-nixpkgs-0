From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] azure-pipelines-agent: init at v4.272.0
Date: Tue, 19 May 2026 12:28:57 +0000
Message-ID: <426308.rc3266240478@nixpkgs.nixlore.dev>
In-Reply-To: <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
References: <426308@nixpkgs.nixlore.dev> <426308.patch.25a901c9f63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426308#discussion_r3266240478
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/az/azure-pipelines-agent/package.nix b/pkgs/by-name/az/azure-pipelines-agent/package.nix
> @@ -0,0 +1,304 @@
> [...]
> +  nugetDeps = ./deps.json;
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  preCheck = ''
> +    mkdir -p _layout/externals
> +    ln -s ${nodejs_20} _layout/externals/node20_1

Leaving this line in - as opposed to removing it like in the postinstall section - is intentional?
