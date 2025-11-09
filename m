From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Sun, 09 Nov 2025 18:33:23 +0000
Message-ID: <441878.rc2508241312@nixpkgs.nixlore.dev>
In-Reply-To: <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev> <441878.patch.63b4d66ff5d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r2508241312
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/home-automation/home-assistant.nix b/nixos/modules/services/home-automation/home-assistant.nix
> @@ -324,6 +343,28 @@ in
> [...]
> +      description = ''
> +        List of custom themes to load.
> +
> +        Available themes can be found below `pkgs.home-assistant-custom-themes`.
> +
> +        ::: {.note}
> +        If this list is non-empty and `frontend.themes` is not already defined
> +        in `services.home-assistant.config`, the module will automatically set

```suggestion
        in {option}`services.home-assistant.config`, the module will automatically set
```
