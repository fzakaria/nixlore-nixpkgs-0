From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: fix version, modernize
Date: Wed, 23 Sep 2026 20:04:49 +0000
Message-ID: <555550.rc4086772537@nixpkgs.nixlore.dev>
In-Reply-To: <555550.rc3845016381@nixpkgs.nixlore.dev>
References: <555550@nixpkgs.nixlore.dev> <555550.rc3845016381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555550#discussion_r4086772537
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/gnuradio-modules/fosphor/default.nix b/pkgs/development/gnuradio-modules/fosphor/default.nix
> @@ -26,13 +26,17 @@
> [...]
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitea {
> +    domain = "gitea.osmocom.org";
> +    owner = "sdr";
> +    repo = "gr-fosphor";
>      rev = "74d54fc0b3ec9aeb7033686526c5e766f36eaf24";
> +    forceFetchGit = true;

I just saw this old comment (I technically got to it within a month!), but I added one.
