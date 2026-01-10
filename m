From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 14:49:34 +0000
Message-ID: <478575.rc2678727550@nixpkgs.nixlore.dev>
In-Reply-To: <478575.r3646772267@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.r3646772267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678727550
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix b/pkgs/applications/editors/jetbrains/ides/pycharm-oss.nix
> @@ -1,8 +1,8 @@
>  {
>    lib,
> -  mkJetBrainsProduct,
> +  mkPyCharmProduct,
>    mkJetBrainsSource,
> -  pyCharmCommonOverrides,
> +  ...

These are callPackage args, right? Why the `...`?
