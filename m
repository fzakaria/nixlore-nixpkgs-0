From: "theCapypara" <theCapypara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: switch builder to use extendMkDerivation pattern
Date: Sat, 10 Jan 2026 19:37:27 +0000
Message-ID: <478575.rc2678925844@nixpkgs.nixlore.dev>
In-Reply-To: <478575.rc2678727550@nixpkgs.nixlore.dev>
References: <478575@nixpkgs.nixlore.dev> <478575.rc2678727550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478575#discussion_r2678925844
X-GitHub-Login: theCapypara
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

It doesn't use `mkJetBrainsProduct` anymore and I didn't want to introduce an extra function just for PyCharm in the `default.nix`, so it also gets `mkPyCharmProduct` passed. Happy for any suggestions to make this cleaner!
