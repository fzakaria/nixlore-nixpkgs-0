From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Thu, 09 Jul 2026 04:32:42 +0000
Message-ID: <539810.rc3548901219@nixpkgs.nixlore.dev>
In-Reply-To: <539810.r4659762450@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.r4659762450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3548901219
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oo/oo7-pam/package.nix b/pkgs/by-name/oo/oo7-pam/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    inherit (oo7.meta)
> +      homepage
> +      changelog
> +      license
> +      maintainers
> +      platforms
> +      ;
> +    description = "${oo7.meta.description} (PAM)";

```suggestion
    description = "${oo7.meta.description} (PAM modules)";
```

Might as well make it explicit.
