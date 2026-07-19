From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ipinfo: init at 5.3.0
Date: Sun, 19 Jul 2026 23:01:28 +0000
Message-ID: <534855.rc3611522661@nixpkgs.nixlore.dev>
In-Reply-To: <534855.patch.f77cf7b50dcf@nixpkgs.nixlore.dev>
References: <534855@nixpkgs.nixlore.dev> <534855.patch.f77cf7b50dcf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534855#discussion_r3611522661
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipinfo/default.nix b/pkgs/development/python-modules/ipinfo/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  dependencies = [
> +    aiohttp
> +    cachetools
> +    requests
> +  ];
> +
> +  meta = {
> +    homepage = "https://github.com/ipinfo/python";

```suggestion
    homepage = "https://github.com/ipinfo/python";
    changelog = "https://github.com/ipinfo/python/releases/tag/v${finalAttrs.version}";
```
