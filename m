From: "GraysonTinker" <GraysonTinker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Infinidream: init at 0.16.1
Date: Fri, 18 Sep 2026 01:02:26 +0000
Message-ID: <564296.rc4042792573@nixpkgs.nixlore.dev>
In-Reply-To: <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
References: <564296@nixpkgs.nixlore.dev> <564296.patch.df1f2d823206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564296#discussion_r4042792573
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/in/infinidream/package.nix b/pkgs/by-name/in/infinidream/package.nix
> @@ -0,0 +1,123 @@
> [...]
> +
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "e-dream-ai";
> +    repo = "client";
> +    rev = "6a9f5a8";

```suggestion
    tag = "v${finalAttrs.version}";
```
