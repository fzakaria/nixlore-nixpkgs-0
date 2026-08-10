From: "tomasz-feliksik" <tomasz-feliksik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openlogi: 0.3.4 -> 0.6.25, add Linux support
Date: Mon, 10 Aug 2026 19:25:08 +0000
Message-ID: <550846.rc3752679251@nixpkgs.nixlore.dev>
In-Reply-To: <550846.rc3749462638@nixpkgs.nixlore.dev>
References: <550846@nixpkgs.nixlore.dev> <550846.rc3749462638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550846#discussion_r3752679251
X-GitHub-Login: tomasz-feliksik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openlogi/package.nix b/pkgs/by-name/op/openlogi/package.nix
> @@ -42,15 +66,35 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>    ];
>  
>    cargoBuildFlags = [
>      "--package=openlogi"
>      "--package=openlogi-gui"
> +  ]
> +  # The background agent gained Linux support in 0.6.19; it is what the GUI
> +  # talks to over agent.sock for device control.

removed
