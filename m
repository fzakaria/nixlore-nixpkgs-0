From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-terminal-exec-mkhl: drop
Date: Tue, 20 Jan 2026 01:23:22 +0000
Message-ID: <480126.rc2706445888@nixpkgs.nixlore.dev>
In-Reply-To: <480126.rc2702240761@nixpkgs.nixlore.dev>
References: <480126@nixpkgs.nixlore.dev> <480126.rc2702240761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480126#discussion_r2706445888
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -1775,6 +1775,10 @@ mapAliases {
>    wxGTK33 = wxwidgets_3_3; # Added 2025-07-20
>    xbrightness = throw "'xbrightness' has been removed as it is unmaintained"; # Added 2025-08-28
>    xbursttools = throw "'xbursttools' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-12
> +  xdg-terminal-exec-mkhl = warnAlias "
> +    'xdg-terminal-exec-mkhl' has been removed due to being behind the xdg-terminal-exec spec for too long,

`xdg-terminal-exec` is the reference implementation of a proposed, same-named, freedesktop specification.
`xdg-terminal-exec-mkhl` is an alternative implementation of that spec that hasn't been updated in over a year and is stuck on an old version of the spec. 
So `xdg-terminal-exec-mkhl` is compatible with version `0.10.x` of `xdg-terminal-exec`, however the spec changed significantly on version `0.11.0` and a bit in version `0.12.0`.
I thought `xdg-terminal-exec-mkhl` might update after while, but the upstream dev seems to be too busy.
