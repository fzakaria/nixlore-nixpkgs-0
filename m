From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] volatility3: use license from `lib.licenses`
Date: Wed, 19 Aug 2026 23:25:23 +0000
Message-ID: <554235.rc3817473664@nixpkgs.nixlore.dev>
In-Reply-To: <554235.rc3816905170@nixpkgs.nixlore.dev>
References: <554235@nixpkgs.nixlore.dev> <554235.rc3816905170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554235#discussion_r3817473664
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vo/volatility3/package.nix b/pkgs/by-name/vo/volatility3/package.nix
> @@ -54,11 +54,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
> [...]
>      homepage = "https://www.volatilityfoundation.org/";
>      changelog = "https://github.com/volatilityfoundation/volatility3/releases/tag/${finalAttrs.src.tag}";
> -    license = {
> -      # Volatility Software License 1.0
> -      free = false;
> -      url = "https://www.volatilityfoundation.org/license/vsl-v1.0";
> -    };
> +    license = lib.licenses.vol-sl;

IMHO, the problematic part of the "VOLATILTY SOFTWARE LICENSE" is the copyleft obligations. I can't remember if that was the trigger or something else back in 2021 to set it to non-free.
