From: "HeitorAugustoLN" <HeitorAugustoLN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] emacs/wrapper: add support for fonts in Linux
Date: Sat, 17 Oct 2026 05:00:02 +0000
Message-ID: <563175.rc4301468236@nixpkgs.nixlore.dev>
In-Reply-To: <563175.rc4098003754@nixpkgs.nixlore.dev>
References: <563175@nixpkgs.nixlore.dev> <563175.rc4098003754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563175#discussion_r4301468236
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/build-support/wrapper.sh b/pkgs/applications/editors/emacs/build-support/wrapper.sh
> @@ -50,6 +50,18 @@ export emacsWithPackages_siteLisp=@wrapperSiteLisp@
> [...]
> +    export XDG_DATA_DIRS="@wrapperSiteData@:$XDG_DATA_DIRS"
> +else
> +    export XDG_DATA_DIRS="@wrapperSiteData@"
> +fi
> +
> +if [[ @withFontconfig@ == true ]]
> +then
> +    export FONTCONFIG_FILE=@wrapperFontconfigFile@

Done, also done it for XDG_DATA_DIRS
