From: "squat" <squat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 19:37:45 +0000
Message-ID: <509346.rc3075366528@nixpkgs.nixlore.dev>
In-Reply-To: <509346.rc3074901059@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.rc3074901059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3075366528
X-GitHub-Login: squat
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

Yes!
