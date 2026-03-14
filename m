From: "twoneis" <twoneis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osmium: init at 0.0.16
Date: Sat, 14 Mar 2026 10:51:52 +0000
Message-ID: <497201.rc2935114031@nixpkgs.nixlore.dev>
In-Reply-To: <497201.rc2934349323@nixpkgs.nixlore.dev>
References: <497201@nixpkgs.nixlore.dev> <497201.rc2934349323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497201#discussion_r2935114031
X-GitHub-Login: twoneis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/os/osmium/package.nix b/pkgs/by-name/os/osmium/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +    libxcomposite
> +    libxdamage
> +    libxrandr
> +    libxkbcommon
> +    libgbm
> +    nspr
> +    nss
> +    gtk3

If I remove them I get a number of `auto-patchelf could not satisfy dependency` errors.
