From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 21:03:26 +0000
Message-ID: <478575.rc2678982339@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678727550@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678727550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678982339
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

I'll probably need to clone this locally to fully understand, but my instinct is that unnecessary `...` is a code smell. How come `mkJetBrainsProduct` and `mkPyCharmProduct` get supplied unconditionally?
