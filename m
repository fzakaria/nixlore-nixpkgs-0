From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.powercalc: init at 1.20.0
Date: Wed, 01 Oct 2025 12:49:19 +0000
Message-ID: <447189.rc2394457939@nixpkgs.nixlore.dev>
In-Reply-To: <447189.patch.98353f01881c@nixpkgs.nixlore.dev>
References: <447189@nixpkgs.nixlore.dev> <447189.patch.98353f01881c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447189#discussion_r2394457939
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/powercalc/package.nix b/pkgs/servers/home-assistant/custom-components/powercalc/package.nix
> @@ -0,0 +1,29 @@
> [...]
> +    tag = "v${version}";
> +    hash = "sha256-vXehSBH5weiWnv+6++mhPtRSM6vknshdm1hxp+hq0N4=";
> +  };
> +
> +  dependencies = [ numpy ];
> +
> +  meta = with lib; {
> +    changelog = "https://github.com/bramstroker/homeassistant-powercalc/releases/tag/v${version}";

```suggestion
    changelog = "https://github.com/bramstroker/homeassistant-powercalc/releases/tag/${src.tag}";
```
