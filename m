From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ww-manager: init at 2.1.12
Date: Wed, 12 Aug 2026 19:13:25 +0000
Message-ID: <551550.rc3769564023@nixpkgs.nixlore.dev>
In-Reply-To: <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
References: <551550@nixpkgs.nixlore.dev> <551550.patch.7bf5024fd857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551550#discussion_r3769564023
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ww-manager/default.nix b/pkgs/development/python-modules/ww-manager/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +    command = "ww --version";
> +  };
> +
> +  pythonImportsCheck = [
> +    "ww_manager"
> +  ];
> +
> +  meta = with lib; {

Please remove the `with lib;` as we discourage large `with` around attrs/objects now

You'll need to put `lib.` in front of `licenses` and `maintainers`
