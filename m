From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rtklib-ex: init at 2.5.0
Date: Tue, 19 Aug 2025 09:44:17 +0000
Message-ID: <434823.rc2284719013@nixpkgs.nixlore.dev>
In-Reply-To: <434823@nixpkgs.nixlore.dev>
References: <434823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434823#discussion_r2284719013
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rt/rtklib-explorer/package.nix b/pkgs/by-name/rt/rtklib-explorer/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +
> +  passthru = {
> +    updateScript = nix-update-script { };
> +  };
> +
> +  meta = {
> +    description = "RTKLIB explorer";
> +    homepage = "https://rtkexplorer.com/";

Please add a changelog:

```suggestion
    homepage = "https://rtkexplorer.com";
    changelog = "https://github.com/rtklibexplorer/RTKLIB/releases/tag/${src.tag}";
```

This will make auto-updates easier to handle.
