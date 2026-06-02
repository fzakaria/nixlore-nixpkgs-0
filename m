From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Tue, 02 Jun 2026 16:11:57 +0000
Message-ID: <487046.rc3342693548@nixpkgs.nixlore.dev>
In-Reply-To: <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.patch.3b8d94ca86e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3342693548
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +
> +## Variables controlling pnpmBuildHook {#pnpm-build-hook-variables}
> +
> +### pnpm Exclusive Variables {#pnpm-build-hook-exclusive-variables}
> +
> +#### `pnpmBuildScript` {#pnpm-build-hook-script}
> +
> +Controls the script ran to build the package. By default it is `build`, but it is recommended to set the name explicitly.

I think `pnpmBuildScript` shouldn't be set when upstream uses the `build` script, the packager should rely on the default `build` value here, just as you did when migrating some of the packages.
```suggestion
Controls the script ran to build the package, by default it is `build`.
```
