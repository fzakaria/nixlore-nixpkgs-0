From: "Notarin" <Notarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mew: init at 1.0-unstable-2025-06-20
Date: Wed, 26 Nov 2025 08:44:22 +0000
Message-ID: <463370.rc2564005392@nixpkgs.nixlore.dev>
In-Reply-To: <463370.rc2563950707@nixpkgs.nixlore.dev>
References: <463370@nixpkgs.nixlore.dev> <463370.rc2563950707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463370#discussion_r2564005392
X-GitHub-Login: Notarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/me/mew/package.nix b/pkgs/by-name/me/mew/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    "PREFIX=$(out)"
> +  ];
> +  meta = with lib; {
> +    description = "mew is a efficient dynamic menu for Wayland, an effective port of dmenu to Wayland.";
> +    homepage = "https://codeberg.org/sewn/mew";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ Notarin ];
> +    platforms = platforms.linux;

oops, thank you.
