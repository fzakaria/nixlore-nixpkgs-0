From: "LuckShiba" <LuckShiba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dankcalendar: init at 1.6.1
Date: Sat, 05 Sep 2026 18:38:29 +0000
Message-ID: <556440.rc3941659862@nixpkgs.nixlore.dev>
In-Reply-To: <556440.patch.b0dbf58d7ac8@nixpkgs.nixlore.dev>
References: <556440@nixpkgs.nixlore.dev> <556440.patch.b0dbf58d7ac8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556440#discussion_r3941659862
X-GitHub-Login: LuckShiba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/da/dankcalendar/package.nix b/pkgs/by-name/da/dankcalendar/package.nix
> @@ -0,0 +1,90 @@
> [...]
> +
> +  subPackages = [ "cmd/dcal" ];
> +
> +  # Embeds the quickshell UI into the binary, as upstream's Makefile does for
> +  # releases. Untagged builds carry no UI and require an external shell dir.
> +  tags = [ "withshell" ];
> +
> +  # Mirror `make -C core sync-shell`: bake the quickshell UI into the

Can't we just _actually_ run sync-shell instead?
