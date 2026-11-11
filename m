From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] vimPlugins: update on 2026-11-09
Date: Wed, 11 Nov 2026 08:20:44 +0000
Message-ID: <586430.rc4535533959@nixpkgs.nixlore.dev>
In-Reply-To: <586430.patch.64375c67e74a@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev> <586430.patch.64375c67e74a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430#discussion_r4535533959
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3269,6 +3269,7 @@ assertNoAdditions {
>        "nvchad.cheatsheet.simple"
>        "nvchad.blink.config"
>        # Circular dependency with base46
> +      "nvchad.themes.api"
>        "nvchad.utils"

issue: I don't think the comment is positioned correctly anymore.


```suggestion
      "nvchad.themes.api"
      # Circular dependency with base46
      "nvchad.utils"
```

or just delete it. I'd need to know the implementation details of the plugin to understand it.


```suggestion
      "nvchad.themes.api"
      "nvchad.utils"
```
