From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Tue, 15 Sep 2026 16:42:30 +0000
Message-ID: <552619.rc4018010147@nixpkgs.nixlore.dev>
In-Reply-To: <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.patch.eb2178d26027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r4018010147
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260915164230.WQ0i_DMMIIArEZiqOmsAq8Njq8WKOKLrBuXqE9DHp-I@z>

> diff --git a/pkgs/by-name/cu/culmus-fancy/package.nix b/pkgs/by-name/cu/culmus-fancy/package.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "culmus-fancy";
> +  version = "0.0.20240129.1";
> +
> +  # Each font is maintained independently from the main Culmus project
> +  # and the main website <https://culmus.sourceforge.io/fancy/>
> +  # doesn't provide versioned links. Downloading directly from
> +  # upstream would break builds on update.
> +  # We rely on the Debian package for consistent versioning.

We could use web.archive.org here, too. Please condense the comment to at most 2 lines.
