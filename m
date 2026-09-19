From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mycli: 1.44.2 -> 2.20.0
Date: Sat, 19 Sep 2026 14:32:21 +0000
Message-ID: <522107.rc4053451788@nixpkgs.nixlore.dev>
In-Reply-To: <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
References: <522107@nixpkgs.nixlore.dev> <522107.patch.80398a84a276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522107#discussion_r4053451788
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/clickdc/default.nix b/pkgs/development/python-modules/clickdc/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeCheckInputs = [
> +    pydantic
> +    pytestCheckHook
> +  ];
> +
> +  pythonImportsCheck = [ "clickdc" ];
> +
> +  # upstream tests require pyright (unavailable) and an older click API

I don't understand why pyright is unavailable.

Is there an issue upstream tracking the click issue?
