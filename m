From: "Superredstone" <Superredstone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spotiflac: init at 7.1.6
Date: Fri, 06 Feb 2026 14:10:02 +0000
Message-ID: <486412.rc2774346043@nixpkgs.nixlore.dev>
In-Reply-To: <486412.rc2774263333@nixpkgs.nixlore.dev>
References: <486412@nixpkgs.nixlore.dev> <486412.rc2774263333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486412#discussion_r2774346043
X-GitHub-Login: Superredstone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotiflac/package.nix b/pkgs/by-name/sp/spotiflac/package.nix
> @@ -0,0 +1,89 @@
> [...]
> +      fetcherVersion = 1;
> +    };
> +    pnpmRoot = "frontend";
> +  };
> +
> +  overrideModAttrs = {
> +    preBuild = ''
> +      wails build -tags webkit2_41 -o spotiflac

I was wondering for two days straight why the build process started two times

EDIT: typo
