From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/onlyoffice: require a user supplied nonce
Date: Sun, 16 Nov 2025 01:18:29 +0000
Message-ID: <462100.rc2530778551@nixpkgs.nixlore.dev>
In-Reply-To: <462100.patch.5c2683eb21b2@nixpkgs.nixlore.dev>
References: <462100@nixpkgs.nixlore.dev> <462100.patch.5c2683eb21b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462100#discussion_r2530778551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/onlyoffice.nix b/nixos/modules/services/web-apps/onlyoffice.nix
> @@ -26,17 +22,14 @@ in
> [...]
> -        This file should set a 'secure_link_secret' nginx variable,
> -        and ideally be managed by a
> -        [secret managing scheme](https://wiki.nixos.org/wiki/Comparison_of_secret_managing_schemes).
> +        File holding nginx configuration that sets the nonce used to create secret links.
> +
> +        Example:
> +        ```
> +        set $secure_link_secret "changeme"

```suggestion
        set $secure_link_secret "changeme";
```
