From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcu: init at 1.1.119
Date: Tue, 22 Jul 2025 01:33:07 +0000
Message-ID: <427032.rc2220752170@nixpkgs.nixlore.dev>
In-Reply-To: <427032.rc2218190391@nixpkgs.nixlore.dev>
References: <427032@nixpkgs.nixlore.dev> <427032.rc2218190391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427032#discussion_r2220752170
X-GitHub-Login: jmbaur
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

I needed some other fixes to make this work, but it now builds for macos
