From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/regreet: set greeter user home to a writable state dir
Date: Fri, 13 Nov 2026 23:28:58 +0000
Message-ID: <531211.rc4569833220@nixpkgs.nixlore.dev>
In-Reply-To: <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
References: <531211@nixpkgs.nixlore.dev> <531211.patch.8a0717bb0664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531211#discussion_r4569833220
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/display-managers/regreet.nix b/nixos/modules/services/display-managers/regreet.nix
> @@ -147,6 +153,25 @@ in
> [...]
> +      Consider setting
> +      ```
> +        users.users.${userName}.home = ${dataDir}; # Directory is created by this module automatically
> +      ```
> +      or using
> +      ```
> +        services.greetd.settings.default_session.user = "greeter"; # The default
> +      ```

````suggestion
      or setting the default again
			```
        services.greetd.settings.default_session.user = "greeter"; # The default
      ```
````
