From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nanobot: init at 0.4.2
Date: Wed, 08 Jul 2026 03:03:19 +0000
Message-ID: <538524.rc3540953929@nixpkgs.nixlore.dev>
In-Reply-To: <538524.rc3535255799@nixpkgs.nixlore.dev>
References: <538524@nixpkgs.nixlore.dev> <538524.rc3535255799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538524#discussion_r3540953929
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/na/nanobot/package.nix b/pkgs/by-name/na/nanobot/package.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  pythonRelaxDeps = true;
> +
> +  dependencies =
> +    with python3Packages;
> +    [
> +      anthropic
> +      boto3

I may look in the wrong place, but in this file, it is under optional-dependencies: https://github.com/HKUDS/nanobot/blob/a7b8a9ed46304063c7ca0eb08cd1e34a4cc32c16/pyproject.toml#L62
