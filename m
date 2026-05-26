From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant.custom-components.smarthq: init at 1.1.0
Date: Tue, 26 May 2026 07:03:24 +0000
Message-ID: <524307.rc3301843846@nixpkgs.nixlore.dev>
In-Reply-To: <524307.patch.38d20638bc55@nixpkgs.nixlore.dev>
References: <524307@nixpkgs.nixlore.dev> <524307.patch.38d20638bc55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524307#discussion_r3301843846
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/smarthq/package.nix b/pkgs/servers/home-assistant/custom-components/smarthq/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +  };
> +
> +  dependencies = [
> +    aiohttp
> +  ];
> +
> +  meta = {
> +    changelog = "https://github.com/geappliances/geappliances-smarthq-integration/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/geappliances/geappliances-smarthq-integration/releases/tag/${finalAttrs.src.tag}";
```

Semantics.
