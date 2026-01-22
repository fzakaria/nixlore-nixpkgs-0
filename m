From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 10:20:34 +0000
Message-ID: <470575.rc2716245455@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2715615929@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2715615929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2716245455
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +    services = {
> +      libinput.enable = true;
> +      xserver = {
> +        enable = true;
> +        windowManager.dwm = {
> +          enable = true;
> +          package = dwm;
> +        };

Sorry not sure what you mean with "the module should be integrated into that one rather than being seperate like this"?
