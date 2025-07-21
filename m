From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpx-aiohttp: init at 0.1.8
Date: Mon, 21 Jul 2025 03:01:15 +0000
Message-ID: <426983.rc2218102264@nixpkgs.nixlore.dev>
In-Reply-To: <426983.patch.53042a3cf6a9@nixpkgs.nixlore.dev>
References: <426983@nixpkgs.nixlore.dev> <426983.patch.53042a3cf6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426983#discussion_r2218102264
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx-aiohttp/default.nix b/pkgs/development/python-modules/httpx-aiohttp/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "httpx_aiohttp"
> +  ];
> +
> +  meta = {
> +    description = "Transports for httpx to work atop aiohttp.";

```suggestion
    description = "Transports for httpx to work atop aiohttp";
```
