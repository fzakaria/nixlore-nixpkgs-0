From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixos/ovn: init module
Date: Fri, 16 Oct 2026 03:27:35 +0000
Message-ID: <566699.rc4290626400@nixpkgs.nixlore.dev>
In-Reply-To: <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
References: <566699@nixpkgs.nixlore.dev> <566699.patch.647b12cb87c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566699#discussion_r4290626400
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/ovn.nix b/nixos/modules/virtualisation/ovn.nix
> @@ -0,0 +1,679 @@
> [...]
> +    };
> +
> +    controller = {
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether to run configured OVN controller instances.";
> +      };

```suggestion
      enable = mkEnableOption "Whether to run configured OVN controller instances.";
```

I wouldn't block on this, but stylistically using mkEnableOption exists for default false options.
