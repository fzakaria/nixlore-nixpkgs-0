From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Mon, 30 Mar 2026 02:33:09 +0000
Message-ID: <441878.rc3007228763@nixpkgs.nixlore.dev>
In-Reply-To: <441878@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3007228763
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +  passthru.isHomeAssistantTheme = true;
> +
> +  meta = {
> +    description = "Material Design 3 Theme for Home Assistant";
> +    homepage = "https://github.com/Nerwyn/material-you-theme";
> +    license = lib.licenses.asl20;
> +    maintainers = with lib.maintainers; [ jpinz ];
> +    platforms = lib.platforms.all;

```suggestion
```
It's automatically set to `nodejs.meta.platforms` by `buildNpmPackage`
