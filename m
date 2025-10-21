From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dprint-plugins: update all plugins
Date: Tue, 21 Oct 2025 11:07:49 +0000
Message-ID: <453928.rc2447717632@nixpkgs.nixlore.dev>
In-Reply-To: <453928.rc2447408260@nixpkgs.nixlore.dev>
References: <453928@nixpkgs.nixlore.dev> <453928.rc2447408260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453928#discussion_r2447717632
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dp/dprint/plugins/update-plugins.py b/pkgs/by-name/dp/dprint/plugins/update-plugins.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i python -p nix 'python3.withPackages (pp: [ pp.requests ])'
> +#!nix-shell -i python -p nix nixfmt-rfc-style 'python3.withPackages (pp: [ pp.requests ])'

```suggestion
#!nix-shell -i python -p nix nixfmt 'python3.withPackages (pp: [ pp.requests ])'
```

Should we still use `nixfmt-rfc-style` in updateScript even after https://github.com/NixOS/nixpkgs/commit/b3bc1e31d0fc920cc11a79ed4f4bd202961addfb?

https://github.com/NixOS/nixpkgs/blob/b149d260a7e05008f9a1d2c30b721efb09b45448/pkgs/top-level/aliases.nix#L1909-L1915
