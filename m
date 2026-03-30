From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/home-assistant: add themes support
Date: Mon, 30 Mar 2026 02:34:54 +0000
Message-ID: <441878.rc3007231666@nixpkgs.nixlore.dev>
In-Reply-To: <441878@nixpkgs.nixlore.dev>
References: <441878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441878#discussion_r3007231666
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix b/pkgs/servers/home-assistant/custom-themes/material-you-theme/package.nix
> @@ -0,0 +1,44 @@
> [...]
> +    repo = "material-you-theme";
> +    tag = version;
> +    hash = "sha256-xJXhvKwp/l08/ZWi3OcGPmCdsUiMjBDwrKz5OIpD2t8=";
> +  };
> +
> +  npmDepsHash = "sha256-g133Je2Md4nKLZucSeM6TVEdaCsR2Ja1Aj2kf7JQk6w=";
> +
> +  dontNpmBuild = true;

```suggestion
```
not needed if we override `buildPhase`
