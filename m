From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] extism-js: build from source
Date: Mon, 20 Apr 2026 15:07:27 +0000
Message-ID: <500048.rc3111656202@nixpkgs.nixlore.dev>
In-Reply-To: <500048.rc3111194213@nixpkgs.nixlore.dev>
References: <500048@nixpkgs.nixlore.dev> <500048.rc3111194213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500048#discussion_r3111656202
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/extism-js-core/package.nix b/pkgs/by-name/ex/extism-js-core/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "extism";
> +    repo = "js-pdk";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-CLyH0gDtw988cTcw4B86/kejfbYWMXEVG9Y6PKAZazE=";
> +  };

```suggestion
  inherit (extism-js) version src;
```
