From: "20Finger-Squared" <20Finger-Squared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/dwm: init module
Date: Thu, 22 Jan 2026 10:17:28 +0000
Message-ID: <470575.rc2716233947@nixpkgs.nixlore.dev>
In-Reply-To: <470575.rc2715631154@nixpkgs.nixlore.dev>
References: <470575@nixpkgs.nixlore.dev> <470575.rc2715631154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470575#discussion_r2716233947
X-GitHub-Login: 20Finger-Squared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/dwm/module.nix b/nixos/modules/programs/dwm/module.nix
> @@ -0,0 +1,628 @@
> [...]
> +        example = lib.literalExpresion ''
> +          {
> +            modifier = "MODKEY|ShiftMask";
> +            key = "XK_q";
> +            function = "quit";
> +            argument = "0";
> +          }
> +        '';

Ahh thanks I was wondering if there was a way to preview the docs
