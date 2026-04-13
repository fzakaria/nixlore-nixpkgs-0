From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linkding: init at v1.45.0
Date: Mon, 13 Apr 2026 18:07:35 +0000
Message-ID: <509346.rc3074901059@nixpkgs.nixlore.dev>
In-Reply-To: <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
References: <509346@nixpkgs.nixlore.dev> <509346.patch.5c55071c5b8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509346#discussion_r3074901059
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

I get a HTTP 404 not found on this URL. Did you mean https://github.com/sissbruecker/linkding/blob/master/docs/src/content/docs/options.md? It would be good to use the hash from the package definition in this URL, to make sure users see the documentation relevant for the version they are installing.
