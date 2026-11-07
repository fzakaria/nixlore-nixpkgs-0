From: "wnka" <wnka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eternal-terminal: 7.0.0 -> 7.1.1
Date: Sat, 07 Nov 2026 23:49:09 +0000
Message-ID: <583310.rc4504208411@nixpkgs.nixlore.dev>
In-Reply-To: <583310.rc4502567109@nixpkgs.nixlore.dev>
References: <583310@nixpkgs.nixlore.dev> <583310.rc4502567109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583310#discussion_r4504208411
X-GitHub-Login: wnka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/et/eternal-terminal/package.nix b/pkgs/by-name/et/eternal-terminal/package.nix
> @@ -55,11 +70,21 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  nativeCheckInputs = [
> +    ctestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  inherit disabledTests;
> +
> +  preCheck = ''

I think I did what you specified, tests are still getting skipped as defined
