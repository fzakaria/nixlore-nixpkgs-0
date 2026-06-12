From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ci/treefmt: use wrapper from `pkgs.treefmt`
Date: Fri, 12 Jun 2026 17:30:38 +0000
Message-ID: <530947.rc3405130517@nixpkgs.nixlore.dev>
In-Reply-To: <530947.rc3401358202@nixpkgs.nixlore.dev>
References: <530947@nixpkgs.nixlore.dev> <530947.rc3401358202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530947#discussion_r3405130517
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/ci/treefmt.nix b/ci/treefmt.nix
> @@ -1,122 +1,179 @@
> [...]
> +          "*.tsx"
> +          "*.d.ts"
> +          "*.d.cts"
> +          "*.d.mts"
> +          "*.json"
> +          "*.jsonc"
> +          "*.css"
> +        ];

JSON was excluded at the program level (initially with config file, but i turned all of these into CLI args). I guess removing `"*.json"` from `includes` would be easier
