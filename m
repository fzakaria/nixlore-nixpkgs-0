From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] texlyre: init at 0.9.0
Date: Tue, 09 Jun 2026 09:05:35 +0000
Message-ID: <527886.rc3379329931@nixpkgs.nixlore.dev>
In-Reply-To: <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
References: <527886@nixpkgs.nixlore.dev> <527886.patch.116e5bbb44f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527886#discussion_r3379329931
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/texlyre/package.nix b/pkgs/by-name/te/texlyre/package.nix
> @@ -0,0 +1,120 @@
> [...]
> +    npm run generate:configs
> +    npm run generate:userdata-interfaces
> +
> +    # writes to languages.config.json
> +    npm run i18n:coverage
> +
> +    # writes version from package.json to sw.js (the service worker script)
> +    node scripts/pm.cjs tsx scripts/update-sw-version.js

These are already part of the [prod-build script](https://github.com/TeXlyre/texlyre/blob/6b6011d007401c58d1ee3f87c6032ff62890411a/package.json#L23), although I still had to run `generate:configs` for the interface to show up

```suggestion
    npm run generate:configs
```
