From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vue-language-server: 3.2.9 -> 3.3.6
Date: Fri, 03 Jul 2026 18:43:12 +0000
Message-ID: <537169.rc3521454625@nixpkgs.nixlore.dev>
In-Reply-To: <537169.patch.990f3a5ccaf4@nixpkgs.nixlore.dev>
References: <537169@nixpkgs.nixlore.dev> <537169.patch.990f3a5ccaf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537169#discussion_r3521454625
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
> @@ -4,30 +4,41 @@
> [...]
> +  nodejs-slim_22,
>    nodejs,
>    nix-update-script,
>    makeBinaryWrapper,
>  }:
>  let
> -  pnpm = pnpm_10_34_0;
> +  pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };

Is this still necessary?
