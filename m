From: "SandaruKasa" <SandaruKasa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugns.*: set hydraPlatforms = [ ];
Date: Tue, 07 Jul 2026 20:06:54 +0000
Message-ID: <538855.rc3539332290@nixpkgs.nixlore.dev>
In-Reply-To: <538855.patch.504cf96fd0d7@nixpkgs.nixlore.dev>
References: <538855@nixpkgs.nixlore.dev> <538855.patch.504cf96fd0d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538855#discussion_r3539332290
X-GitHub-Login: SandaruKasa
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

I think it will completely override `meta` from the previous attributes
