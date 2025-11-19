From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cryptomator-cli: init at 0.6.2
Date: Wed, 19 Nov 2025 00:04:18 +0000
Message-ID: <462118.rc2539999027@nixpkgs.nixlore.dev>
In-Reply-To: <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
References: <462118@nixpkgs.nixlore.dev> <462118.patch.46fb0c6a4b06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462118#discussion_r2539999027
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/cryptomator-cli/package.nix b/pkgs/by-name/cr/cryptomator-cli/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +      --add-flags "-Xmx256m" \
> +      --add-flags "--module org.cryptomator.cli/org.cryptomator.cli.CryptomatorCli" \
> +      --prefix PATH : "${
> +        lib.makeBinPath [
> +          jdk
> +          glib
> +        ]
> +      }" \

 `jdk` shouldn't be needed, you already make a shell wrapper on `${jdk}/bin/java`. I'm not sure if is `glib` needed, I usually see it in GUI applications
```suggestion
```
