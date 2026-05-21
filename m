From: "AiyionPrime" <AiyionPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openocd-adi: init at 0.12.0-1.3.1-1
Date: Thu, 21 May 2026 14:52:39 +0000
Message-ID: <522658.rc3282108719@nixpkgs.nixlore.dev>
In-Reply-To: <522658.rc3282075506@nixpkgs.nixlore.dev>
References: <522658@nixpkgs.nixlore.dev> <522658.rc3282075506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522658#discussion_r3282108719
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openocd-adi/package.nix b/pkgs/by-name/op/openocd-adi/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +    # openocd disables the vendored libraries that use submodules and replaces them with nix versions.
> +    # this works out as one of the submodule sources seems to be flakey.
> +    fetchSubmodules = false;
> +  };
> +  nativeBuildInputs = old.nativeBuildInputs ++ [
> +    autoreconfHook
> +  ];
> +  meta = {

No, I definitely do, I'd like to duplicate as little as possible.
It's just the first time packaging by overriding another package for me,
I'm still reading through nix documentation :sweat_smile:.
