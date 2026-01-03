From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: add cygwin system builder
Date: Sat, 03 Jan 2026 14:09:19 +0000
Message-ID: <476593.rc2658941913@nixpkgs.nixlore.dev>
In-Reply-To: <476593@nixpkgs.nixlore.dev>
References: <476593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476593#discussion_r2658941913
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/maintainers/scripts/cygwin/cygwin-system.nix b/nixos/maintainers/scripts/cygwin/cygwin-system.nix
> @@ -0,0 +1,48 @@
> [...]
> +        default = [ ];
> +      };
> +    };
> +  };
> +
> +  config = {
> +
> +    environment.corePackages =

Eventually this should be removed when either the defaults all work, or we make them system-dependent
