From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] ci/treefmt: add biome
Date: Wed, 20 Aug 2025 13:18:34 +0000
Message-ID: <435259.rc2288149700@nixpkgs.nixlore.dev>
In-Reply-To: <435259.patch.3c0eec623643@nixpkgs.nixlore.dev>
References: <435259@nixpkgs.nixlore.dev> <435259.patch.3c0eec623643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435259#discussion_r2288149700
X-GitHub-Login: MattSturgeon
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

spaces -> tabs could be controversial and seems an unnecessary diff (IMO).

Could we configure biome to either ignore css for now, or use spaces?

What (if anything) do we have configured in our editorconfig for css indentation?
