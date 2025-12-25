From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mquickjs: init at 0-unstable-2026-11-09
Date: Thu, 25 Dec 2025 19:53:25 +0000
Message-ID: <474181.rc2647239455@nixpkgs.nixlore.dev>
In-Reply-To: <474181.patch.1174e2a418da@nixpkgs.nixlore.dev>
References: <474181@nixpkgs.nixlore.dev> <474181.patch.1174e2a418da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474181#discussion_r2647239455
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mq/mquickjs/package.nix b/pkgs/by-name/mq/mquickjs/package.nix
> @@ -0,0 +1,64 @@
> [...]
> +
> +  doCheck = true;
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp ./mqjs $out/bin/

```suggestion
    install -Dm755 ./mqjs -t $out/bin
```
