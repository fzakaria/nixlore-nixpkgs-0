From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] television: add wrapper helper
Date: Sun, 31 Aug 2025 21:11:43 +0000
Message-ID: <438728.rc2312629245@nixpkgs.nixlore.dev>
In-Reply-To: <438728.rc2312187597@nixpkgs.nixlore.dev>
References: <438728@nixpkgs.nixlore.dev> <438728.rc2312187597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438728#discussion_r2312629245
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/television/package.nix b/pkgs/by-name/te/television/package.nix
> @@ -1,60 +1,96 @@
> [...]
> +        television/utils/shell/completion.fish \
> +        television/utils/shell/completion.zsh
> +
> +      mkdir -p "$share/share"
> +      cp -r cable/unix "$share/share"
> +
> +      wrapProgram "$out/bin/tv" \
> +        --add-flags "--cable-dir $share/share"

I'll send a patch upstream and see if they find it useful first.
