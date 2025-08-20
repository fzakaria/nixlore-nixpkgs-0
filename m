From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/treefmt: add biome
Date: Wed, 20 Aug 2025 13:23:59 +0000
Message-ID: <435259.rc2288163531@nixpkgs.nixlore.dev>
In-Reply-To: <435259.rc2288149700@nixpkgs.nixlore.dev>
References: <435259@nixpkgs.nixlore.dev> <435259.rc2288149700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435259#discussion_r2288163531
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/style.css b/doc/style.css
> @@ -1,267 +1,267 @@
>  html {
> -    line-height: 1.15;
> -    -webkit-text-size-adjust: 100%;
> +	line-height: 1.15;
> +	-webkit-text-size-adjust: 100%;

Oh, that's spaces -> tabs, yes I agree. I somehow thought it was the other way around - didn't look closely enough.

I will add an editorconfig entry, that should do it.
