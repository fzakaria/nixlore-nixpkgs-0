From: "VuiMuich" <VuiMuich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nushell, nushellPlugins: 0.109.1 -> 0.110.0, move from `pkgs/shells` to `pkgs/by-name`
Date: Thu, 29 Jan 2026 13:02:23 +0000
Message-ID: <482961.rc2741541210@nixpkgs.nixlore.dev>
In-Reply-To: <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
References: <482961@nixpkgs.nixlore.dev> <482961.patch.2c0617ed829b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482961#discussion_r2741541210
X-GitHub-Login: VuiMuich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/nushell/plugins/default.nix b/pkgs/shells/nushell/plugins/default.nix
> @@ -1,67 +0,0 @@
> [...]
> -                touch $out
> -                ${nu} -n -c "plugin add --plugin-config $out ${plugin}"
> -                ${nu} -n -c "plugin use --plugin-config $out ${plugin}"
> -              '';
> -          }
> -        );
> -      in
> -      withChecks

Where would we move this checks? Would we even want to keep them?
