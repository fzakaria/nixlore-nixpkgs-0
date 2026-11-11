From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] vimPlugins: update on 2026-11-09
Date: Wed, 11 Nov 2026 14:18:41 +0000
Message-ID: <586430.rc4538994437@nixpkgs.nixlore.dev>
In-Reply-To: <586430.rc4535533959@nixpkgs.nixlore.dev>
References: <586430@nixpkgs.nixlore.dev> <586430.rc4535533959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586430#discussion_r4538994437
X-GitHub-Login: khaneliman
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

Oops, fixed it. They are both the same issue so kept in group.
