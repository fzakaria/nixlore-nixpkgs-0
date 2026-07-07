From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugns.*: set hydraPlatforms = [ ];
Date: Tue, 07 Jul 2026 20:24:15 +0000
Message-ID: <538855.rc3539426118@nixpkgs.nixlore.dev>
In-Reply-To: <538855.rc3539332290@nixpkgs.nixlore.dev>
References: <538855@nixpkgs.nixlore.dev> <538855.rc3539332290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538855#discussion_r3539426118
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -71,6 +71,8 @@ let
>  
>                runHook postInstall
>              '';
> +
> +            meta.hydraPlatforms = [ ];

Hmmm you're right. This isn't super intuitive to me lol
