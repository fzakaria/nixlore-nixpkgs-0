From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnunet-messenger-cli: init at 0.3.1
Date: Tue, 29 Jul 2025 18:15:33 +0000
Message-ID: <429400.rc2240609625@nixpkgs.nixlore.dev>
In-Reply-To: <429400.rc2240595801@nixpkgs.nixlore.dev>
References: <429400@nixpkgs.nixlore.dev> <429400.rc2240595801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429400#discussion_r2240609625
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gn/gnunet-messenger-cli/package.nix b/pkgs/by-name/gn/gnunet-messenger-cli/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +  meta = {
> +    description = "Decentralized, privacy-preserving networking framework for secure peer-to-peer communication";
> +    homepage = "https://git.gnunet.org/messenger-cli.git";
> +    license = lib.licenses.gpl3Plus;
> +    platforms = lib.platforms.all;
> +    teams = with lib.teams; [ ngi ];
> +    maintainers = [ lib.maintainers.ethancedwards8 ];

Good point. Will add.
