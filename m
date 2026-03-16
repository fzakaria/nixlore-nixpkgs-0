From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.teltasync: init at 0.2.0
Date: Mon, 16 Mar 2026 03:24:20 +0000
Message-ID: <500170.rc2937955428@nixpkgs.nixlore.dev>
In-Reply-To: <500170.patch.f8013bd38378@nixpkgs.nixlore.dev>
References: <500170@nixpkgs.nixlore.dev> <500170.patch.f8013bd38378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500170#discussion_r2937955428
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/teltasync/default.nix b/pkgs/development/python-modules/teltasync/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  build-system = [ uv-build ];
> +
> +  dependencies = [
> +    aiohttp
> +    pydantic
> +  ];
> +
> +  doCheck = true;

```suggestion
```
I believe this is set true by default in this builder
