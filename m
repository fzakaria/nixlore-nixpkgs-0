From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledfx: 2.0.111 -> 2.1.0
Date: Tue, 28 Oct 2025 21:35:45 +0000
Message-ID: <456585.rc2471114114@nixpkgs.nixlore.dev>
In-Reply-To: <456585.patch.e1426a5d767d@nixpkgs.nixlore.dev>
References: <456585@nixpkgs.nixlore.dev> <456585.patch.e1426a5d767d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456585#discussion_r2471114114
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/ledfx/package.nix b/pkgs/by-name/le/ledfx/package.nix
> @@ -1,19 +1,28 @@
> [...]
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    hash = "sha256-b6WHulQa1er0DpMfeJLqqb4z8glUt1dHvvNigXgrf7Y=";
> +  src = fetchFromGitHub {
> +    owner = "LedFx";
> +    repo = "LedFx";
> +    tag = "v2.1.0";

```suggestion
    tag = "v${version}";
```
