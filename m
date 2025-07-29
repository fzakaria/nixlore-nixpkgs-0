From: "Sulfiore" <Sulfiore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deezer-desktop: init at 7.0.120
Date: Tue, 29 Jul 2025 18:06:18 +0000
Message-ID: <429417.rc2240589676@nixpkgs.nixlore.dev>
In-Reply-To: <429417.rc2240568242@nixpkgs.nixlore.dev>
References: <429417@nixpkgs.nixlore.dev> <429417.rc2240568242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429417#discussion_r2240589676
X-GitHub-Login: Sulfiore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deezer-desktop/package.nix b/pkgs/by-name/de/deezer-desktop/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +    description = "Next generation notepad-based calculator, built with extendibility and privacy in mind";
> +    homepage = "https://github.com/aunetx/deezer-linux/";
> +    downloadPage = "https://github.com/aunetx/deezer-linux/releases";
> +    license = licenses.unfree;
> +    maintainers = with maintainers; [ aunetx ];
> +    platforms = platforms.linux;
> +    mainProgram = "deezer-desktop";
> +  };

Thank you, ~~speaking of maintainers. I added the maintainer of the original repo, but if i'm maintaining the nixpkgs, should I add my name ?~~

I've figured it out
