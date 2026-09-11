From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aurral: init at 2.8.0
Date: Fri, 11 Sep 2026 21:23:30 +0000
Message-ID: <552984.rc3993504470@nixpkgs.nixlore.dev>
In-Reply-To: <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
References: <552984@nixpkgs.nixlore.dev> <552984.patch.396c1a93ab05@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552984#discussion_r3993504470
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
> @@ -0,0 +1,114 @@
> [...]
> +    owner = "lklynet";
> +    repo = "aurral";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-Ceo5CHIGa+98XFLazqmAyAV64rzDYqB0gvJ95AKwfUk=";
> +  };
> +
> +  # Specifies files to package leveraging npm & nix hooks. Not used by upstream.
> +  # Remove engine constraint not matching upstream dockerfile.

Huh didn't realize they have those mixed up when I asked about the version. But thanks for moving closer to what upstream tests and promotes anyway.
