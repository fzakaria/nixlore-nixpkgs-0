From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib.meta.getDarwinApp{,'}: init
Date: Sun, 09 Aug 2026 02:48:39 +0000
Message-ID: <539500.rc3742401192@nixpkgs.nixlore.dev>
In-Reply-To: <539500.rc3681816616@nixpkgs.nixlore.dev>
References: <539500@nixpkgs.nixlore.dev> <539500.rc3681816616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539500#discussion_r3742401192
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/meta.nix b/lib/meta.nix
> @@ -581,6 +581,94 @@ rec {
> [...]
> +
> +    :::
> +  */
> +  getDarwinApp =
> +    x:
> +    getDarwinApp' x (
> +      x.meta.mainDarwinApp or (
> +        # This could be turned into an error when 23.05 is at end of life

Thanks.
