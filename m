From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Mon, 21 Jul 2025 04:59:36 +0000
Message-ID: <427032.rc2218190391@nixpkgs.nixlore.dev>
In-Reply-To: <427032.patch.1f06af6dfa92@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.patch.1f06af6dfa92@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2218190391
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bc/bcu/package.nix b/pkgs/by-name/bc/bcu/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +  meta = {
> +    description = "NXP i.MX remote control and power measurement tools";
> +    homepage = "https://github.com/nxp-imx/bcu";
> +    license = lib.licenses.bsd3;
> +    mainProgram = "bcu";
> +    maintainers = [ lib.maintainers.jmbaur ];
> +    platforms = lib.platforms.linux;

The upstream seems to also support Mac
```suggestion
    platforms = lib.platforms.linux ++ lib.platforms.darwin;
```
