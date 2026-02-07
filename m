From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 12:42:53 +0000
Message-ID: <464258.rc2777500756@nixpkgs.nixlore.dev>
In-Reply-To: <464258.rc2777234322@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.rc2777234322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777500756
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/rollo-printer/package.nix b/pkgs/by-name/ro/rollo-printer/package.nix
> @@ -0,0 +1,43 @@
> [...]
> +    meta
> +    ;
> +
> +  buildInputs = [
> +    cups
> +  ];
> +
> +  makeFlags = [

I can, the configure script sees this as a hard dependency. It's probably for the executable, or to install to the CUPS directory in `$out`?

I've added a small comment, I don't really want to make the derivation too verbose.
