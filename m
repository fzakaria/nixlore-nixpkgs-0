From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fontconfig: default `useEmbeddedBitmaps` to `true` on 26.05
Date: Fri, 24 Apr 2026 11:08:33 +0000
Message-ID: <454989.rc3137275835@nixpkgs.nixlore.dev>
In-Reply-To: <454989.patch.93788c99a628@nixpkgs.nixlore.dev>
References: <454989@nixpkgs.nixlore.dev> <454989.patch.93788c99a628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454989#discussion_r3137275835
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
> @@ -322,14 +318,12 @@ See <https://github.com/NixOS/nixpkgs/issues/481673>.
> [...]
> -
> -  Also see the list of available settings for [Dovecot 2.3](https://doc.dovecot.org/2.3/settings/core/) or [2.4](https://doc.dovecot.org/2.4.2/core/summaries/settings.html).
> -
>  - Cinnamon has been updated to 6.6, please check the [upstream announcement](https://www.linuxmint.com/rel_zena_whatsnew.php) for more details.
> 
>  - Budgie has been updated to 10.10, please check the [upstream announcement](https://buddiesofbudgie.org/blog/budgie-10-10-released) for more details.
> 
> +- `fonts.fontconfig.useEmbeddedBitmaps` is now set to `true` by default.

This statement is incorrect. It's only `true` by default for `system.stateVersion` >= `26.05`...
