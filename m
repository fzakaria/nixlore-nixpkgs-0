From: "Sped0n" <Sped0n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hunk: init at 0.16.0
Date: Fri, 08 May 2026 11:45:09 +0000
Message-ID: <517626.rc3208420382@nixpkgs.nixlore.dev>
In-Reply-To: <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
References: <517626@nixpkgs.nixlore.dev> <517626.patch.a88f61cda9c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517626#discussion_r3208420382
X-GitHub-Login: Sped0n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hu/hunk/package.nix b/pkgs/by-name/hu/hunk/package.nix
> @@ -0,0 +1,65 @@
> [...]
> +
> +  dontBuild = true;
> +  dontConfigure = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +    mkdir -p $out/bin
> +    install -m755 bin/hunk $out/bin/hunk

perhaps we should also copy the [skills directory](https://github.com/modem-dev/hunk/tree/main/skills/hunk-review)?

since [`hunk skill path`](https://github.com/modem-dev/hunk/blob/b4429c1ce9cd3abb387e39c418151188aa2254df/src/core/cli.ts#L138) depends on it
