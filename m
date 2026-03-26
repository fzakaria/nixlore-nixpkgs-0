From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qwen-code: 0.10.5 -> 0.13.1
Date: Thu, 26 Mar 2026 16:32:05 +0000
Message-ID: <500712.rc2996224840@nixpkgs.nixlore.dev>
In-Reply-To: <500712.patch.faa301bf8e1a@nixpkgs.nixlore.dev>
References: <500712@nixpkgs.nixlore.dev> <500712.patch.faa301bf8e1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500712#discussion_r2996224840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
> @@ -14,16 +14,17 @@
> [...]
>      repo = "qwen-code";
>      tag = "v${finalAttrs.version}";
> -    hash = "sha256-k6o8X98f7zMgB5gsw1cX8rfxE88LTgz5qgDTZ+rLeMA=";
> +    hash = "sha256-Ym9VT0CMf9DM0wKB9whXdBzAW4Ycx8QqPKOEwgrZqRw=";
>    };
>  
> -  npmDepsHash = "sha256-L5Ga/TZ1dhlZWx9cCk988dIax4w92B2L4uviUSsgn1c=";
> +  npmDepsFetcherVersion = 2;

```suggestion
  npmDepsFetcherVersion = 3;
```

please go straight to the newest version
