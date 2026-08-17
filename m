From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] trailbase: init at 0.32.2
Date: Mon, 17 Aug 2026 12:07:45 +0000
Message-ID: <552737.rc3796182526@nixpkgs.nixlore.dev>
In-Reply-To: <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
References: <552737@nixpkgs.nixlore.dev> <552737.patch.8c996ba5679f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552737#discussion_r3796182526
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trailbase/package.nix b/pkgs/by-name/tr/trailbase/package.nix
> @@ -0,0 +1,124 @@
> [...]
> +      ;
> +    inherit pnpm;
> +    fetcherVersion = 4;
> +    hash = "sha256-ue2hqveVMWEIB9GUD3NCohPO2VW2G+17L/OqLhz6UeE=";
> +    pnpmInstallFlags = [
> +      "--fetch-retries=5"
> +      "--fetch-timeout=300000"
> +    ];

why is this needed? default flags are not necessary?
