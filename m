From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] electron.wrapElectronHook: init
Date: Mon, 29 Jun 2026 17:18:30 +0000
Message-ID: <487711.rc3493510355@nixpkgs.nixlore.dev>
In-Reply-To: <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
References: <487711@nixpkgs.nixlore.dev> <487711.patch.c046c0c630cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487711#discussion_r3493510355
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/electron-wrap.section.md b/doc/hooks/electron-wrap.section.md
> @@ -0,0 +1,186 @@
> [...]
> +or if `electron-pacakger` is used and `asar=true` is not passed. In that case the path that is wrapped will be
> +a directory, not an archive file.
> +
> +#### `electronWrapperName` {#electron-wrap-hook-name}
> +
> +Controls the name of the wrapper program.
> +This will be output to `{!outputBin}/bin/$name`, which is either `$bin` or `$out` in that order of precedence.
> +Often does not need to be set, and `meta.mainProgram` should be set instead.

Should probably explicitly mention that it actually uses `meta.mainProgram` by default
