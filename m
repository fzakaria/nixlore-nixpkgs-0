From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] session-desktop: build from source
Date: Fri, 26 Sep 2025 17:45:14 +0000
Message-ID: <445474.rc2383067277@nixpkgs.nixlore.dev>
In-Reply-To: <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
References: <445474@nixpkgs.nixlore.dev> <445474.patch.42363e5193eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445474#discussion_r2383067277
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
> @@ -1,67 +1,412 @@
> [...]
> +
> +    # some important things that did not run because of --ignore-scripts
> +    yarn run postinstall
> +  '';
> +
> +  buildInputs = [
> +    # openssl # needed by @signalapp/better-sqlite3 if sqlcipher-crypto-custom.patch is not applied
> +  ];

```suggestion
```
