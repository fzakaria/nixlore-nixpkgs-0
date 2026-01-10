From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:49:59 +0000
Message-ID: <478575.rc2678727798@nixpkgs.nixlore.dev>
In-Reply-To: <478575.r3646772267@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.r3646772267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678727798
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm.nix b/pkgs/applications/editors/jetbrains/ides/pycharm.nix
> @@ -2,11 +2,11 @@
> [...]
>    fetchurl,
> -  mkJetBrainsProduct,
> +  mkPyCharmProduct,
>    libdbm,
>    fsnotifier,
> -  pyCharmCommonOverrides,
>    musl,
> +  ...

Same
