From: "74k1" <74k1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] booklore: init at 1.18.5, nixos/booklore: init module, nixos/tests/booklore: init tests
Date: Fri, 31 Oct 2025 21:09:32 +0000
Message-ID: <425872.rc2482685848@nixpkgs.nixlore.dev>
In-Reply-To: <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
References: <425872@nixpkgs.nixlore.dev> <425872.patch.013ffe8fb457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425872#discussion_r2482685848
X-GitHub-Login: 74k1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/booklore.nix b/nixos/modules/services/web-apps/booklore.nix
> @@ -0,0 +1,331 @@
> [...]
> +      environmentFile = mkOption {
> +        type = secret;
> +        example = "/run/secrets/booklore";
> +        default = null;
> +        description = ''
> +          Path of a file with extra environment variables to be loaded from disk.
> +          This file is not added to the nix store, so it can be used to pass secrets to BookLore.
> +          Refer to the [documentation](https://github.com/adityachandelgit/BookLore?tab=readme-ov-file#-remote-authentication-trusted-header-sso-forward-auth) for options.

```suggestion
          Refer to the [documentation](https://booklore-app.github.io/booklore-docs/docs/installation#create-environment-file) for options.
```

The original link doesn't seem to exist anymore. I believe this is the most appropriate one.
