From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nbtexplorer: init at 2.8.0
Date: Wed, 01 Oct 2025 07:01:38 +0000
Message-ID: <447651.rc2393636648@nixpkgs.nixlore.dev>
In-Reply-To: <447651.patch.08032442c1ed@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev> <447651.patch.08032442c1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651#discussion_r2393636648
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbtexplorer/default.nix b/pkgs/by-name/nb/nbtexplorer/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  meta = with lib; {
> +    description = "NBT editor for Minecraft game data";
> +    homepage = "https://github.com/jaquadro/NBTExplorer";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    # I won't call myself a maintainer since this didn't receive updates
> +    # in 8 Years but if it ever updates count me in as the maintainer
> +    maintainers = with maintainers; [];

Please add yourself as maintainer.
