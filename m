From: "YTG1234" <YTG1234@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] culmus-fancy: init at 0.0.20240129.1
Date: Sat, 17 Oct 2026 13:17:44 +0000
Message-ID: <552619.rc4302785173@nixpkgs.nixlore.dev>
In-Reply-To: <552619.rc4018010147@nixpkgs.nixlore.dev>
References: <552619@nixpkgs.nixlore.dev> <552619.rc4018010147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552619#discussion_r4302785173
X-GitHub-Login: YTG1234
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

@SuperSandro2000 Sorry for the ping, could you follow up please?
