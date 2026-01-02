From: "EpicEric" <EpicEric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sandhole: init module
Date: Fri, 02 Jan 2026 09:15:42 +0000
Message-ID: <476020.rc2657159928@nixpkgs.nixlore.dev>
In-Reply-To: <476020.rc2657097334@nixpkgs.nixlore.dev>
References: <476020@nixpkgs.nixlore.dev> <476020.rc2657097334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476020#discussion_r2657159928
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sandhole.nix b/nixos/modules/services/networking/sandhole.nix
> @@ -0,0 +1,163 @@
> [...]
> +          :::
> +
> +        '';
> +        example = true;
> +      };
> +
> +      settings = lib.mkOption {
> +        type = types.attrsOf types.anything;

The attributes can be strings, paths, booleans, or unsigned integers. I will make that more explicit.
