From: "av-gal" <av-gal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autobrr: 1.71.0 -> 1.73.0
Date: Mon, 16 Feb 2026 21:01:38 +0000
Message-ID: <490331.rc2814030171@nixpkgs.nixlore.dev>
In-Reply-To: <490331.patch.432467cb9062@nixpkgs.nixlore.dev>
References: <490331@nixpkgs.nixlore.dev> <490331.patch.432467cb9062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490331#discussion_r2814030171
X-GitHub-Login: av-gal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autobrr/package.nix b/pkgs/by-name/au/autobrr/package.nix
> @@ -6,7 +6,7 @@
>    stdenvNoCC,
>    nix-update-script,
>    nodejs,
> -  pnpm_9,
> +  pnpm,

Is there a reason you're using `pnpm` here instead of `pnpm_10`? I think this will break the build if `pnpm` gets updated to `pnpm_11` before autobrr is ready for it.
