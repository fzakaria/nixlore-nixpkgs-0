From: "dvn0" <dvn0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 18:34:45 +0000
Message-ID: <429114.rc2237534050@nixpkgs.nixlore.dev>
In-Reply-To: <429114.rc2237464353@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.rc2237464353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2237534050
X-GitHub-Login: dvn0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +
> +  meta = {
> +    homepage = "https://git.sr.ht/~marcin-serwin/anarch-re";
> +    description = "A fork of a suckless FPS";
> +    maintainers = with lib.maintainers; [ dvn0 ];
> +    license = lib.licenses.cc0;
> +    platforms = lib.platforms.unix;

I added you as another maintainer and switched it to all platforms.
