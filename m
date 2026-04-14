From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Tue, 14 Apr 2026 16:28:28 +0000
Message-ID: <509346.rc3080968554@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074901059@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074901059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3080968554
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
> @@ -0,0 +1,404 @@
> [...]
> +      example = {
> +        LD_DISABLE_BACKGROUND_TASKS = "True";
> +        LD_DISABLE_URL_VALIDATION = "True";
> +        LD_ENABLE_OIDC = "True";
> +      };
> +      description = ''
> +        Additional environment variables passed to linkding.
> +        Refer to the [linkding documentation](https://github.com/sissbruecker/linkding/blob/master/docs/Options.md)

That's a good option, we can go with that. I seem to remember having run into the exact same thing; there's probably a solution in a few places in nixpkgs, but I don't remember what it was. Maybe something as silly as copying the commit ID and making the update script support changing that.
