From: "erichelgeson" <erichelgeson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fireminipro: init at v0.0.7
Date: Wed, 15 Oct 2025 13:05:02 +0000
Message-ID: <452097.rc2432489779@nixpkgs.nixlore.dev>
In-Reply-To: <452097.rc2431249385@nixpkgs.nixlore.dev>
References: <452097@nixpkgs.nixlore.dev> <452097.rc2431249385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452097#discussion_r2432489779
X-GitHub-Login: erichelgeson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fi/fireminipro/package.nix b/pkgs/by-name/fi/fireminipro/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = {
> +    description = "Modern, cross-platform graphical front-end for the Minipro programmer software";
> +    homepage = "https://github.com/Jartza/fireminipro";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ nulleric ];
> +    platforms = lib.platforms.linux;

I have no MacOS machine to test nor experience building a nixpkg for MacOS. if someone would like to contribute that, great!
