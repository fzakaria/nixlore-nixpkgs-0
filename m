From: "ccicnce113424" <ccicnce113424@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 10:43:42 +0000
Message-ID: <523462.rc3294284065@nixpkgs.nixlore.dev>
In-Reply-To: <523462.rc3294259764@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.rc3294259764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294284065
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,127 @@
> [...]
> +            }
> +          );
> +        }
> +      );
> +      description = ''
> +        The custom flags for a specific scheduler.
> +      '';
> +    };

I don't think the current options are complicated. If you don't want to use the options provided by the module, you can now use `extraConfig` directly.
