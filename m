From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lerobot: 0.3.3 -> 0.4.0
Date: Wed, 29 Oct 2025 22:58:38 +0000
Message-ID: <456566.rc2475877736@nixpkgs.nixlore.dev>
In-Reply-To: <456566.rc2472247385@nixpkgs.nixlore.dev>
References: <456566@nixpkgs.nixlore.dev> <456566.rc2472247385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456566#discussion_r2475877736
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchcodec/default.nix b/pkgs/development/python-modules/torchcodec/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +  dontUseCmakeConfigure = true;
> +
> +  dependencies = [
> +    torch
> +  ];
> +
> +  env = {
> +    # TODO (@GaetanLepage) I'm not sure which license we are supposedly violating here.

I moved the `torchcodec` init to https://github.com/NixOS/nixpkgs/pull/456843. Let's have the discussion there.
