From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Wed, 07 Jan 2026 00:32:44 +0000
Message-ID: <476981.rc2666694464@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.5b8e08b66bf0@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.5b8e08b66bf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666694464
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pywinbox/default.nix b/pkgs/development/python-modules/pywinbox/default.nix
> @@ -12,15 +12,15 @@
> [...]
>    version = "0.7";
>    pyproject = true;
>  
>    src = fetchFromGitHub {
>      owner = "Kalmat";
>      repo = "PyWinBox";
> -    rev = "refs/tags/v${version}";
> +    rev = "refs/tags/v${finalAttrs.version}";

Same.
