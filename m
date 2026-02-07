From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rollo-printer: init at 1.8.4
Date: Sat, 07 Feb 2026 07:56:40 +0000
Message-ID: <464258.rc2777234322@nixpkgs.nixlore.dev>
In-Reply-To: <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
References: <464258@nixpkgs.nixlore.dev> <464258.patch.6f33da558e15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464258#discussion_r2777234322
X-GitHub-Login: Yarny0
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

Can you add a comment that explains why this is necessary?
