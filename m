From: "Th1nkK1D" <Th1nkK1D@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dankcalendar: init at 1.6.1
Date: Sun, 06 Sep 2026 16:56:41 +0000
Message-ID: <556440.rc3944634684@nixpkgs.nixlore.dev>
In-Reply-To: <556440.rc3941659862@nixpkgs.nixlore.dev>
References: <556440@nixpkgs.nixlore.dev> <556440.rc3941659862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556440#discussion_r3944634684
X-GitHub-Login: Th1nkK1D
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

Good point, that's a lot cleaner.
