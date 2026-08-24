From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradioPackages.fosphor: fix version, modernize
Date: Mon, 24 Aug 2026 15:36:25 +0000
Message-ID: <555550.rc3845016381@nixpkgs.nixlore.dev>
In-Reply-To: <555550.patch.1c19a5c13d6e@nixpkgs.nixlore.dev>
References: <555550@nixpkgs.nixlore.dev> <555550.patch.1c19a5c13d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555550#discussion_r3845016381
X-GitHub-Login: MiniHarinn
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

Should we leave some comment on why `forceFetchGit` is enabled here?
