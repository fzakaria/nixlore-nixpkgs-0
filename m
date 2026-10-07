From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] home-assistant: 2026.9.4 -> 2026.10.0
Date: Wed, 07 Oct 2026 18:52:47 +0000
Message-ID: <571402.rc4210733927@nixpkgs.nixlore.dev>
In-Reply-To: <571402.patch.5cdf4b1e2704@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev> <571402.patch.5cdf4b1e2704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402#discussion_r4210733927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/elgato/default.nix b/pkgs/development/python-modules/elgato/default.nix
> @@ -1,59 +1,70 @@
> [...]
>  
>    pythonImportsCheck = [ "elgato" ];
>  
>    meta = {
>      description = "Python client for Elgato Key Lights";
>      homepage = "https://github.com/frenck/python-elgato";
> -    changelog = "https://github.com/frenck/python-elgato/releases/tag/v${version}";
> +    changelog = "https://github.com/frenck/python-elgato/releases/tag/v${finalAttrs.version}";

```suggestion
    changelog = "https://github.com/frenck/python-elgato/releases/tag/${finalAttrs.src.tag}";
```
