From: "Peritia-System" <Peritia-System@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nbtexplorer: init at 2.8.0
Date: Mon, 06 Oct 2025 06:57:08 +0000
Message-ID: <447651.rc2405101679@nixpkgs.nixlore.dev>
In-Reply-To: <447651.rc2405094883@nixpkgs.nixlore.dev>
References: <447651@nixpkgs.nixlore.dev> <447651.rc2405094883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447651#discussion_r2405101679
X-GitHub-Login: Peritia-System
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nb/nbtexplorer/package.nix b/pkgs/by-name/nb/nbtexplorer/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "NBT editor for Minecraft game data";
> +    homepage = "https://github.com/jaquadro/NBTExplorer";
> +    license = licenses.mit;
> +    platforms = platforms.unix;
> +    maintainers = with maintainers; [peritia];
> +  };

Thanks for the tip again :) really appreciate
