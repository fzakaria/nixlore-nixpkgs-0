From: "drxxmy" <drxxmy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] balatro-mod-manager: init at 0.4.0
Date: Mon, 09 Feb 2026 11:11:28 +0000
Message-ID: <488158.rc2782040014@nixpkgs.nixlore.dev>
In-Reply-To: <488158.rc2778385853@nixpkgs.nixlore.dev>
References: <488158@nixpkgs.nixlore.dev> <488158.rc2778385853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488158#discussion_r2782040014
X-GitHub-Login: drxxmy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/balatro-mod-manager/package.nix b/pkgs/by-name/ba/balatro-mod-manager/package.nix
> @@ -0,0 +1,117 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "A mod manager for the game Balatro";
> +    homepage = "https://github.com/skyline69/balatro-mod-manager";
> +    license = licenses.gpl3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ mhdask ];

@SigmaSquadron, sure thing! I'm just a bit unsure how to approach that. Should I open another PR to add myself in a maintainers list and as a co-maintainer of this package?
