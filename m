From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 1.0.0
Date: Thu, 19 Feb 2026 23:49:44 +0000
Message-ID: <489528.rc2830692343@nixpkgs.nixlore.dev>
In-Reply-To: <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev> <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528#discussion_r2830692343
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
> @@ -1,55 +1,105 @@
> [...]
> -    hash = "sha256-FnNNJ6WHR8KCsW+1hPIYddxQlUvpPc+SRbaxAcdVEUk=";
> +    rev = "v${version}";
>    };
>  
> -  cargoHash = "sha256-2Drty/dj9HCG86rPt4RgexU83vKMnGFETbOT11Puy/0=";
> +  nativeBuildInputs =
> +    [ ]
> +    ++ lib.optional hasNotifyFeature pkg-config

```suggestion
  nativeBuildInputs =
    lib.optional hasNotifyFeature pkg-config
```
